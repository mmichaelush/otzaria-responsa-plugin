import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:responsa_helper/src/log.dart';
import 'package:responsa_helper/src/server/api_error.dart';
import 'package:responsa_helper/src/server/build_coordinator.dart';
import 'package:responsa_helper/src/server/helper_service.dart';
import 'package:responsa_helper/src/native/responsa_win32.dart';
import 'package:responsa_helper/src/server/peer_session.dart';

typedef _JsonHandler =
    Future<Map<String, Object?>> Function(Map<String, Object?> body);

/// שכבת ה-HTTP מעל [HelperService]. כללי האבטחה (docs/PROTOCOL.md §2) נאכפים
/// לפני הניתוב, על כל בקשה.
class HttpApi {
  HttpApi(
    this._service, {
    required this.port,
    this.heartbeat = const Duration(seconds: 10),
    this.buildStreamLimit = const Duration(seconds: 100),
    int? Function(int clientPort)? clientSession,
    String? Function(int clientPort)? clientExe,
    int? ownSession,
  }) : _clientExe = clientExe ?? _defaultClientExe(port),
       _clientSession =
           clientSession ??
           ((clientPort) =>
               PeerSession.ofClient(clientPort: clientPort, serverPort: port)),
       _ownSession = ownSession ?? PeerSession.own {
    _get = {
      '/health': (_) async => _service.health(),
      '/status': (_) => _service.status(),
      '/icon': (_) => _service.icon(),
      '/diagnostics': (_) => _service.diagnostics(),
      '/catalog/export': (_) => _service.export(),
      '/otzaria/icons': (request) => _service.otzariaIcons(
        clientExe: switch (request['clientPort']) {
          final int clientPort => _clientExe(clientPort),
          _ => null,
        },
      ),
    };
    _post = {
      '/catalog/cancel': (_) async => {
        'ok': true,
        'wasRunning': _service.builds.cancel(),
      },
      '/catalog/search': _service.search,
      '/catalog/browse': _service.browse,
      '/catalog/books': _service.books,
      '/book/open': _service.open,
      '/reference/open': _service.openReference,
      '/text/search': _service.searchText,
      '/notes/list': _service.notes.list,
      '/biography': _service.biography.read,
      '/biography/harvest': _service.biography.harvest,
      '/responsa/show': _service.showResponsa,
    };
  }

  final HelperService _service;
  final int port;
  final Duration heartbeat;

  /// זרם בנייה נסגר אחרי הזמן הזה, והתוסף מצטרף שוב (`attach`). אוצריא
  /// מוותרת על הבקשה אחרי 120 שניות אבל אינה סוגרת את החיבור: בבנייה של
  /// ארבע שעות (CD32C במחשב איטי) נשארו פתוחים כך 112 חיבורים עד הסוף.
  final Duration buildStreamLimit;
  final int? Function(int clientPort) _clientSession;
  final String? Function(int clientPort) _clientExe;

  static String? Function(int) _defaultClientExe(int port) => (clientPort) {
    final pid = PeerSession.clientPid(clientPort: clientPort, serverPort: port);
    return pid == null ? null : ResponsaWin32.processImagePath(pid);
  };
  final int? _ownSession;

  static const int maxBodyBytes = 64 * 1024;
  static const String buildPath = '/catalog/build';

  /// נקודת הזיהוי שחנות אוצריא קוראת מהדפדפן, כדי לדעת אם השירות מותקן
  /// ובאיזו גרסה (docs/PROTOCOL.md §2.1). היחידה שדפדפן רשאי לפנות אליה.
  static const String identifyPath = '/.well-known/otzaria-service';
  static const String storeOrigin = 'https://otzaria.org';

  late final Map<String, _JsonHandler> _get;
  late final Map<String, _JsonHandler> _post;

  Future<void> handle(HttpRequest request) async {
    final watch = Stopwatch()..start();
    final response = request.response;
    // נכנס לשורת היומן: "409" לבד אינו מבדיל בין busy, wrongBook ו-windowLimit.
    String? failure;
    response.headers
      ..set(HttpHeaders.cacheControlHeader, 'no-store')
      ..set('X-Content-Type-Options', 'nosniff');
    try {
      final path = request.uri.path;
      if (path != identifyPath) _rejectBrowser(request);
      _guard(request);
      if (path == identifyPath) {
        await _identify(request);
      } else if (path == buildPath) {
        _requireMethod(request, 'POST');
        final body = await _readJson(request);
        final mode = body['mode'] ?? 'start';
        await _streamBuild(request, switch (mode) {
          'start' => _service.startBuild(),
          // השלמת המחברים לרשימה הקיימת (מ-0.6.3).
          'authors' => _service.startBuild(authorsOnly: true),
          'attach' => _service.builds.attach(),
          _ => throw const ApiError.badRequest(
            'mode חייב להיות start, authors או attach.',
          ),
        });
      } else if (_get[path] case final handler?) {
        _requireMethod(request, 'GET');
        final clientPort = request.connectionInfo?.remotePort;
        await _sendJson(
          response,
          200,
          await handler({'clientPort': ?clientPort}),
        );
      } else if (_post[path] case final handler?) {
        _requireMethod(request, 'POST');
        await _sendJson(response, 200, await handler(await _readJson(request)));
      } else {
        throw const ApiError('notFound', 404, 'נקודת קצה לא מוכרת.');
      }
    } on ApiError catch (error) {
      failure = error.status >= 500
          ? '${error.code}: ${error.message}'
          : error.code;
      await _sendError(response, error);
    } catch (error, stackTrace) {
      failure = 'internal';
      logLine(
        'HttpApi: ${request.method} ${request.uri.path}: $error\n$stackTrace',
      );
      await _sendError(
        response,
        ApiError('internal', 500, 'שגיאה פנימית בשירות: $error'),
      );
    } finally {
      logLine(
        '${request.method} ${request.uri.path} ${response.statusCode} '
        '${watch.elapsedMilliseconds}ms${failure == null ? '' : ' $failure'}',
      );
    }
  }

  /// אוצריא פונה מ-Dart ואינה שולחת `Origin` או `Sec-Fetch-*`; דפדפן תמיד
  /// שולח אותן.
  static void _rejectBrowser(HttpRequest request) {
    final headers = request.headers;
    // `headers[...]` ולא `value`: כותרת כפולה הייתה זורקת ומחזירה 500.
    if (headers['origin'] != null ||
        headers['sec-fetch-site'] != null ||
        headers['sec-fetch-mode'] != null) {
      throw const ApiError.forbidden('בקשה מדפדפן אינה מותרת.');
    }
  }

  /// על כל בקשה, גם על נקודת הזיהוי. בדיקת `Host` חוסמת DNS rebinding.
  void _guard(HttpRequest request) {
    final headers = request.headers;
    final hosts = headers[HttpHeaders.hostHeader];
    final host = hosts != null && hosts.length == 1
        ? hosts.single.toLowerCase()
        : null;
    if (host != '127.0.0.1:$port' && host != 'localhost:$port') {
      throw const ApiError.forbidden('כתובת יעד לא מותרת.');
    }
    // משתמש Windows אחר שמחובר למחשב מגיע לאותו 127.0.0.1. הוא יקבל שירות
    // משלו על פורט אחר (bin/responsa_helper.dart).
    final remotePort = request.connectionInfo?.remotePort;
    if (_ownSession != null && remotePort != null) {
      final client = _clientSession(remotePort);
      if (client != null && client != _ownSession) {
        throw const ApiError(
          'otherSession',
          403,
          'השירות הזה שייך למשתמש Windows אחר שמחובר למחשב.',
        );
      }
    }
  }

  /// רק מזהה וגרסה, בלי שום פרט על המחשב או על המשתמש. CORS לאתר החנות
  /// בלבד; `OPTIONS` הוא הבקשה המקדימה שדפדפנים שולחים לרשת מקומית.
  Future<void> _identify(HttpRequest request) async {
    final response = request.response;
    final origins = request.headers['origin'];
    final fromStore = origins?.length == 1 && origins!.single == storeOrigin;
    response.headers.set(HttpHeaders.varyHeader, 'Origin');
    if (fromStore) {
      response.headers.set('Access-Control-Allow-Origin', storeOrigin);
    }
    if (request.method == 'OPTIONS') {
      if (fromStore) {
        response.headers
          ..set('Access-Control-Allow-Methods', 'GET')
          ..set('Access-Control-Allow-Private-Network', 'true');
      }
      response.statusCode = HttpStatus.noContent;
      await _close(response);
      return;
    }
    _requireMethod(request, 'GET');
    await _sendJson(response, 200, const {
      'protocolVersion': 1,
      'serviceId': HelperService.pluginId,
      'serviceVersion': HelperService.serverVersion,
    });
  }

  static void _requireMethod(HttpRequest request, String method) {
    if (request.method != method) {
      throw ApiError(
        'methodNotAllowed',
        405,
        'השיטה ${request.method} אינה נתמכת כאן.',
      );
    }
  }

  static Future<Map<String, Object?>> _readJson(HttpRequest request) async {
    final type = request.headers.contentType;
    if (type == null || type.mimeType != 'application/json') {
      throw const ApiError(
        'unsupportedMediaType',
        415,
        'גוף הבקשה חייב להיות JSON.',
      );
    }
    // ממשיכים לקרוא גם אחרי החריגה: תשובה לפני סוף הגוף נראית ללקוח כמו
    // חיבור שנפל, והמשתמש היה רואה שגיאת רשת במקום הסיבה.
    final bytes = <int>[];
    var received = 0;
    await for (final chunk in request) {
      received += chunk.length;
      if (received <= maxBodyBytes) bytes.addAll(chunk);
    }
    if (received > maxBodyBytes) {
      throw const ApiError('tooLarge', 413, 'גוף הבקשה גדול מדי.');
    }
    if (bytes.isEmpty) return const {};
    try {
      final decoded = jsonDecode(utf8.decode(bytes));
      if (decoded is Map<String, Object?>) return decoded;
    } on FormatException {
      // נופל להודעה האחידה למטה.
    }
    throw const ApiError.badRequest('גוף הבקשה אינו אובייקט JSON תקין.');
  }

  /// ניתוק הלקוח מפסיק רק את ההאזנה, לא את הבנייה.
  Future<void> _streamBuild(
    HttpRequest request,
    Stream<BuildEvent> events,
  ) async {
    final response = request.response
      ..statusCode = 200
      ..bufferOutput = false;
    response.headers.contentType = ContentType(
      'application',
      'x-ndjson',
      charset: 'utf-8',
    );
    final done = Completer<void>();
    var open = true;
    // `flush` שני בזמן שהראשון ממתין זורק, ולכן כל כתיבה ממתינה לקודמתה.
    var writes = Future<void>.value();
    StreamSubscription<BuildEvent>? subscription;

    void finish() {
      if (!done.isCompleted) done.complete();
    }

    void write(Map<String, Object?> json) {
      writes = writes.then((_) async {
        if (!open) return;
        try {
          response.write('${jsonEncode(json)}\n');
          await response.flush();
        } catch (_) {
          open = false;
          await subscription?.cancel();
          finish();
        }
      });
    }

    final ticker = Timer.periodic(heartbeat, (_) {
      write(const {'type': 'heartbeat'});
    });
    final limit = Timer(buildStreamLimit, finish);
    subscription = events.listen(
      (event) => write(event.toJson()),
      onDone: finish,
    );
    // לקוח שהתנתק: מפסיקים להאזין מיד, ולא רק בכתיבה הבאה.
    unawaited(
      response.done.then((_) => finish(), onError: (Object _) => finish()),
    );
    await done.future;
    await subscription.cancel();
    ticker.cancel();
    limit.cancel();
    await writes;
    await _close(response);
  }

  static Future<void> _sendJson(
    HttpResponse response,
    int status,
    Map<String, Object?> body,
  ) async {
    response
      ..statusCode = status
      ..headers.contentType = ContentType.json
      ..write(jsonEncode(body));
    await _close(response);
  }

  static Future<void> _sendError(HttpResponse response, ApiError error) async {
    try {
      // `message` ו-`severity` גם ברמה העליונה: פעולת `localService.post`
      // של אוצריא מציגה אותם למשתמש כמות שהם.
      await _sendJson(response, error.status, {
        'error': error.toJson(),
        'message': error.message,
        'severity': 'error',
      });
    } catch (_) {
      // כותרות כבר נשלחו (באמצע הזרמה) או שהלקוח התנתק; אין למי לדווח.
    }
  }

  static Future<void> _close(HttpResponse response) async {
    try {
      await response.close();
    } catch (_) {
      // לקוח שהתנתק אינו כשל של השירות.
    }
  }
}
