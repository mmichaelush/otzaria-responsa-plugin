import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';

import 'package:ffi/ffi.dart';
import 'package:path/path.dart' as path;
import 'package:win32/win32.dart'
    show
        ES_CONTINUOUS,
        ES_DISPLAY_REQUIRED,
        ES_SYSTEM_REQUIRED,
        SetThreadExecutionState;
import 'package:responsa_helper/src/catalog/responsa_failure.dart';
import 'package:responsa_helper/src/log.dart';
import 'package:responsa_helper/src/native/responsa_author_catalog_reader.dart';
import 'package:responsa_helper/src/native/responsa_author_table_reader.dart';
import 'package:responsa_helper/src/native/responsa_discovery.dart';
import 'package:responsa_helper/src/native/responsa_installation.dart';
import 'package:responsa_helper/src/native/responsa_automation.dart';
import 'package:responsa_helper/src/native/responsa_bibliography_reader.dart';
import 'package:responsa_helper/src/native/responsa_catalog_builder.dart';
import 'package:responsa_helper/src/native/responsa_catalog_writer.dart';
import 'package:responsa_helper/src/native/responsa_installation_discovery.dart';
import 'package:responsa_helper/src/native/responsa_instance.dart';
import 'package:responsa_helper/src/native/responsa_launcher.dart';
import 'package:responsa_helper/src/native/responsa_profile.dart';
import 'package:responsa_helper/src/native/responsa_tree_reader.dart';
import 'package:responsa_helper/src/native/responsa_build_checkpoint.dart';
import 'package:responsa_helper/src/text/responsa_author_table.dart';

/// שלב בבניית הקטלוג, לתצוגה למשתמש.
enum ResponsaBuildStage { starting, scanning, classifying, done, failed }

/// למה בנייה נכשלה. ההחלטות נשענות עליו ולא על טקסט ההודעה.
enum ResponsaBuildFailure {
  busy,
  notSupported,
  notInstalled,
  notRunning,
  elevated,
  treeNotFound,
  notResponding,
  cancelled,
  internal,
}

class ResponsaBuildProgress {
  final ResponsaBuildStage stage;

  /// כמה צמתים נסרקו עד כה. ב-CD25 כ-466 אלף (העץ כולו כ-1.25 מיליון, אבל
  /// פרקים וסימנים אינם נפתחים: `ResponsaCatalogBuilder.mayContainBooks`).
  final int scannedNodes;

  /// ענפים עליונים שנסרקו, מתוך `sectionsTotal` (0 עד תחילת הסריקה). מדד
  /// גס, כי הענפים לא שווים בגודלם - אבל ידוע גם בבנייה הראשונה.
  final int sectionsDone;
  final int sectionsTotal;

  /// כמה ספרים נמצאו. זמין רק בסיום.
  final int books;

  final String? error;

  /// קיים רק בשלב [ResponsaBuildStage.failed].
  final ResponsaBuildFailure? failure;

  /// בר אילן אינו מגיב, והקריאה ממתינה לו.
  final bool waiting;

  /// שורה למשתמש מתחת להתקדמות (למשל: בר אילן קרס והקריאה ממשיכה).
  final String? notice;

  /// כשל שאפשר להמשיך ממנו: בר אילן קרס בפתיחת ספר מסוים. השירות מפעיל אותו
  /// מחדש וממשיך בלי לפתוח את הספר הזה ([ResponsaCatalogBuildService]).
  final ResponsaBuildResume? resume;

  const ResponsaBuildProgress({
    required this.stage,
    this.scannedNodes = 0,
    this.sectionsDone = 0,
    this.sectionsTotal = 0,
    this.books = 0,
    this.waiting = false,
    this.notice,
  }) : error = null,
       failure = null,
       resume = null;

  const ResponsaBuildProgress.failed(
    ResponsaBuildFailure this.failure,
    String this.error, {
    this.resume,
  }) : stage = ResponsaBuildStage.failed,
       scannedNodes = 0,
       sectionsDone = 0,
       sectionsTotal = 0,
       books = 0,
       waiting = false,
       notice = null;

  /// אותה התקדמות, עם [notice]. הודעה שכבר יש נשארת.
  ResponsaBuildProgress withNotice(String? text) =>
      text == null || notice != null || stage == ResponsaBuildStage.failed
      ? this
      : ResponsaBuildProgress(
          stage: stage,
          scannedNodes: scannedNodes,
          sectionsDone: sectionsDone,
          sectionsTotal: sectionsTotal,
          books: books,
          waiting: waiting,
          notice: text,
        );
}

/// מאיפה ממשיכים אחרי קריסה של בר אילן.
class ResponsaBuildResume {
  /// הענף העליון שבו בר אילן קרס.
  final int section;

  /// הצומת שבר אילן קרס בפתיחתו.
  final String culprit;

  /// הצמתים של הענפים שהושלמו לפני [section].
  final List<ResponsaTreeNode> nodes;

  /// כמה פעמים הספר הזה הפיל את בר אילן. מ-[ResponsaBuildSkipList.crashesToSkip]
  /// הוא לא נפתח בהמשך.
  final int crashes;

  const ResponsaBuildResume({
    required this.section,
    required this.culprit,
    required this.nodes,
    required this.crashes,
  });
}

/// ספרים שבר אילן קרס בפתיחתם, לכל התקנה (`build-skip.json` ליד הקטלוג).
/// נקראים ונכתבים באיזולט הקריאה. בר אילן 30 קורס בכל פעם בפתיחת אותו ספר:
/// אחרי הקריסה הראשונה מנסים שוב; אחרי השנייה הספר לא נפתח, ונרשם בלי
/// הפרקים שלו. כך סגירה של בר אילן בידי המשתמש, או קריסה אקראית, אינן
/// מדלגות על ספר לתמיד. כשההתקנה משתנה (טביעת האצבע) הרשימה מתאפסת.
class ResponsaBuildSkipList {
  ResponsaBuildSkipList(this.file);

  final File file;

  /// כמה קריסות באותו ספר עד שהוא לא נפתח.
  static const int crashesToSkip = 2;

  /// מעבר לזה כבר אין טעם לדלג: משהו אחר שבור.
  static const int maxPerInstallation = 10;

  static String _key(String installPath) => installPath.toLowerCase();

  Map<String, Object?> _read() {
    try {
      if (!file.existsSync()) return {};
      final json = jsonDecode(file.readAsStringSync());
      return json is Map<String, Object?> ? json : {};
    } catch (error) {
      logLine('ResponsaBuildSkipList: cannot read ${file.path}: $error');
      return {};
    }
  }

  /// הקריסות לכל ספר בהתקנה, כשטביעת האצבע שלה לא השתנתה.
  Map<String, int> _crashes(
    Map<String, Object?> all,
    String installPath,
    String identity,
  ) {
    final entry = all[_key(installPath)];
    if (entry is! Map || entry['identity'] != identity) return {};
    final crashes = entry['crashes'];
    if (crashes is! Map) return {};
    return {
      for (final MapEntry(:key, :value) in crashes.entries)
        if (key is String && value is int) key: value,
    };
  }

  /// הספרים שלא נפתחים: קרסו [crashesToSkip] פעמים.
  Set<String> forInstallation(String installPath, String identity) => {
    for (final MapEntry(:key, :value) in _crashes(
      _read(),
      installPath,
      identity,
    ).entries)
      if (value >= crashesToSkip) key,
  };

  /// רושם קריסה, ומחזיר כמה פעמים הספר הזה הפיל את בר אילן; `0` כשהרשימה
  /// מלאה או לא נכתבה, ואז לא ממשיכים.
  int recordCrash(String installPath, String identity, String culprit) {
    final all = _read();
    final crashes = _crashes(all, installPath, identity);
    if (!crashes.containsKey(culprit) && crashes.length >= maxPerInstallation) {
      return 0;
    }
    final count = (crashes[culprit] ?? 0) + 1;
    crashes[culprit] = count;
    all[_key(installPath)] = {'identity': identity, 'crashes': crashes};
    try {
      file.writeAsStringSync(const JsonEncoder.withIndent('  ').convert(all));
      return count;
    } catch (error) {
      logLine('ResponsaBuildSkipList: cannot write ${file.path}: $error');
      return 0;
    }
  }

  /// שורה ל-`/diagnostics`, או `null` כשאין קריסות רשומות.
  static String? describe(File file) {
    try {
      if (!file.existsSync()) return null;
      final json = jsonDecode(file.readAsStringSync());
      if (json is! Map) return null;
      final parts = <String>[];
      for (final MapEntry(:key, :value) in json.entries) {
        final crashes = value is Map ? value['crashes'] : null;
        if (crashes is! Map || crashes.isEmpty) continue;
        parts.add(
          '$key: ${[for (final MapEntry(:key, :value) in crashes.entries) '"$key" x$value'].join(', ')}',
        );
      }
      return parts.isEmpty ? null : parts.join('; ');
    } catch (error) {
      return 'unreadable: $error';
    }
  }
}

/// בניית קטלוג פרויקט השו"ת באיזולט רקע, בהליכה חיה על עץ הספרים (ב-CD25 כ-466
/// אלף צמתים, פחות משתי דקות) - ולכן עם דיווח התקדמות וביטול אמיתי. רצה רק
/// לבקשת המשתמש.
class ResponsaCatalogBuildService {
  ResponsaCatalogBuildService();

  Pointer<Int32>? _cancelFlag;

  /// מבטל בנייה שרצה. הביטול אמיתי — הסריקה נעצרת בנקודת הבדיקה הבאה.
  void cancel() {
    final flag = _cancelFlag;
    if (flag != null) flag.value = 1;
  }

  /// [targetPath] הוא היעד הסופי; הבנייה נכתבת לקובץ צדדי ומוחלפת אטומית רק
  /// אחרי שעברה אימות.
  ///
  /// [authorsOnly] — השלמת המחברים לרשימה הקיימת: נקראים רק הנתיבים של
  /// הספרים שבה ([ResponsaCatalogWriter.fillAuthors]).
  Stream<ResponsaBuildProgress> build({
    required String targetPath,
    bool authorsOnly = false,
  }) {
    final controller = StreamController<ResponsaBuildProgress>();
    // בנייה אחת בכל האפליקציה (גם אחרי יציאה מהמסך): שתיים כותבות לאותו
    // `<target>.building`, והשנייה מוחקת את זה של הראשונה.
    if (_active) {
      controller
        ..add(
          const ResponsaBuildProgress.failed(
            ResponsaBuildFailure.busy,
            'רשימת הספרים כבר נקראת כרגע. יש להמתין לסיום.',
          ),
        )
        ..close();
      return controller.stream;
    }
    _start(controller, targetPath, authorsOnly);
    return controller.stream;
  }

  /// האם בנייה כלשהי רצה כרגע — גם כזו שהתחיל מסך שכבר נסגר.
  static bool _active = false;

  /// כמה פעמים ממשיכים אחרי קריסה של בר אילן בבנייה אחת: ניסיון חוזר באותו
  /// ספר, דילוג עליו, ועוד ספר אחד.
  static const int _maxResumes = 3;

  static const ResponsaBuildProgress _cancelled = ResponsaBuildProgress.failed(
    ResponsaBuildFailure.cancelled,
    'קריאת רשימת הספרים בוטלה.',
  );

  Future<void> _start(
    StreamController<ResponsaBuildProgress> controller,
    String targetPath,
    bool authorsOnly,
  ) async {
    if (!Platform.isWindows) {
      controller
        ..add(
          const ResponsaBuildProgress.failed(
            ResponsaBuildFailure.notSupported,
            'פרויקט השו"ת נתמך ב-Windows בלבד.',
          ),
        )
        ..close();
      return;
    }

    final flag = calloc<Int32>();
    _cancelFlag = flag;
    _active = true;
    controller.add(
      const ResponsaBuildProgress(stage: ResponsaBuildStage.starting),
    );
    var fromSection = 0;
    var prior = const <ResponsaTreeNode>[];
    String? notice;
    try {
      for (var resumes = 0; ; resumes++) {
        final launchFailure = await _launch();
        if (launchFailure != null) {
          controller.add(launchFailure);
          return;
        }
        final outcome = await _read(
          _BuildRequest(
            targetPath: targetPath,
            cancelFlagAddress: flag.address,
            fromSection: fromSection,
            prior: prior,
            authorsOnly: authorsOnly,
          ),
          (progress) => controller.add(progress.withNotice(notice)),
        );
        final resume = outcome.resume;
        if (flag.value != 0) {
          controller.add(resume == null ? outcome : _cancelled);
          return;
        }
        if (resume == null || resumes >= _maxResumes) {
          controller.add(outcome);
          return;
        }
        final book = resume.culprit
            .split(ResponsaTreeReader.pathSeparator)
            .last;
        notice = resume.crashes < ResponsaBuildSkipList.crashesToSkip
            ? 'בר אילן קרס בפתיחת "$book". מפעיל אותו מחדש וממשיך.'
            : 'בר אילן קרס שוב בפתיחת "$book" (תקלה בבר אילן עצמו). הקריאה '
                  'ממשיכה בלי לפתוח את הספר הזה; הוא יישאר ברשימה, בלי הפרקים '
                  'שלו.';
        logLine(
          'ResponsaCatalogBuildService: Bar-Ilan crashed opening '
          '"${resume.culprit}" (crash ${resume.crashes}); relaunching and continuing from section '
          '${resume.section + 1} with ${resume.nodes.length} rows kept',
        );
        controller.add(
          ResponsaBuildProgress(
            stage: ResponsaBuildStage.starting,
            scannedNodes: resume.nodes.length,
            sectionsDone: resume.section,
            notice: notice,
          ),
        );
        fromSection = resume.section;
        prior = resume.nodes;
        // תהליך שקרס מסיים לצאת (ו-WER משחרר אותו) רגע אחרי הקריסה.
        await Future<void>.delayed(const Duration(seconds: 3));
        // ביטול בזמן ההמתנה: לא מפעילים את בר אילן שוב.
        if (flag.value != 0) {
          controller.add(_cancelled);
          return;
        }
      }
    } finally {
      await controller.close();
      _cancelFlag = null;
      _active = false;
      calloc.free(flag);
    }
  }

  /// אין בהתקנה קובץ עם רשימת הספרים - הקטלוג נקרא מהעץ של התוכנה החיה,
  /// ולכן הבנייה מעלה אותה בעצמה. `null` כשבר אילן פועל.
  Future<ResponsaBuildProgress?> _launch() async {
    // חריגה כאן (גילוי ההתקנה רץ באיזולט) הייתה נשארת לא מטופלת: הזרם לא
    // נסגר, `_active` נשאר דלוק, וכל פתיחה הייתה נדחית ב"עסוק" עד הפעלה מחדש.
    final ResponsaLaunchResult launch;
    try {
      launch = await ResponsaLauncher.ensureRunning();
    } catch (launchError, stackTrace) {
      logLine(
        'ResponsaCatalogBuildService: ensureRunning: $launchError\n$stackTrace',
      );
      return ResponsaBuildProgress.failed(
        ResponsaBuildFailure.internal,
        'לא ניתן להפעיל את בר אילן: $launchError',
      );
    }
    if (launch.running) return null;
    return ResponsaBuildProgress.failed(
      launch.installPath == null
          ? ResponsaBuildFailure.notInstalled
          : launch.elevated
          ? ResponsaBuildFailure.elevated
          : ResponsaBuildFailure.notRunning,
      launch.message ?? 'לא ניתן להפעיל את בר אילן.',
    );
  }

  /// קריאה אחת באיזולט. מעביר את ההתקדמות ל-[forward], ומחזיר את התוצאה
  /// (`done` או `failed`, אולי עם [ResponsaBuildProgress.resume]).
  Future<ResponsaBuildProgress> _read(
    _BuildRequest request,
    void Function(ResponsaBuildProgress progress) forward,
  ) async {
    final receive = ReceivePort();
    final exit = ReceivePort();
    final error = ReceivePort();
    final result = Completer<ResponsaBuildProgress>();
    void finish(ResponsaBuildProgress progress) {
      if (!result.isCompleted) result.complete(progress);
    }

    receive.listen((message) {
      if (message is! ResponsaBuildProgress || result.isCompleted) return;
      if (message.stage == ResponsaBuildStage.done ||
          message.stage == ResponsaBuildStage.failed) {
        finish(message);
      } else {
        forward(message);
      }
    });
    // איזולט שמת בלי לדווח (קריסת native, זיכרון, הרג) משאיר אחרת את המסך
    // ב"בונה..." לנצח.
    error.listen((message) {
      logLine('ResponsaCatalogBuildService: isolate error: $message');
      finish(
        const ResponsaBuildProgress.failed(
          ResponsaBuildFailure.internal,
          'קריאת רשימת הספרים נכשלה באופן בלתי צפוי.',
        ),
      );
    });
    exit.listen((_) {
      finish(
        const ResponsaBuildProgress.failed(
          ResponsaBuildFailure.internal,
          'קריאת רשימת הספרים הסתיימה בלי תוצאה.',
        ),
      );
    });
    try {
      await Isolate.spawn(
        _buildEntry,
        request.withPort(receive.sendPort),
        onExit: exit.sendPort,
        onError: error.sendPort,
      );
    } catch (spawnError) {
      finish(
        ResponsaBuildProgress.failed(
          ResponsaBuildFailure.internal,
          'לא ניתן להתחיל לקרוא את רשימת הספרים: $spawnError',
        ),
      );
    }
    try {
      return await result.future;
    } finally {
      receive.close();
      exit.close();
      error.close();
    }
  }

  // -------------------------------------------------- מה שרץ באיזולט

  static void _buildEntry(_BuildRequest request) {
    final send = request.sendPort;
    final flag = Pointer<Int32>.fromAddress(request.cancelFlagAddress);
    bool cancelled() => flag.value != 0;
    final skipList = ResponsaBuildSkipList(
      File(path.join(path.dirname(request.targetPath), 'build-skip.json')),
    );
    String? installPath;
    String? identity;
    // מחוץ ל-`try`: אחרי קריסה מוסרים אותו להמשך.
    var prior = request.prior;

    // המחשב לא נכנס למצב שינה מחוסר פעילות בזמן הקריאה: יציאה משינה משביתה
    // את בר אילן, וקריאה של דקות נזרקה. גם המסך: במחשבים עם Modern Standby
    // כיבוי המסך הוא הכניסה לשינה. האיזולט סינכרוני, ולכן כל הקריאה רצה
    // בחוט הזה, וההגדרה משתחררת ב-finally (וגם כשהחוט מסתיים).
    SetThreadExecutionState(
      ES_CONTINUOUS | ES_SYSTEM_REQUIRED | ES_DISPLAY_REQUIRED,
    );
    try {
      // ההתקנה נבחרת לפני המופע והמופע מותאם לה: לכל מופע יכול להיות אתר
      // נתונים אחר, ובנייה ממופע של התקנה אחרת מתארת מאגר שאינו קיים.
      final selection = ResponsaInstallationDiscovery.selectInstallation();
      if (selection == null) {
        send.send(
          const ResponsaBuildProgress.failed(
            ResponsaBuildFailure.notInstalled,
            'לא נמצאה התקנה של בר אילן (פרויקט השו"ת) במחשב.',
          ),
        );
        return;
      }
      final installation = selection.installation;
      installPath = installation.installPath;
      identity = jsonEncode(
        ResponsaInstallationDiscovery.fingerprint(installation).toMeta(),
      );
      // לא מופע חונה מחוץ למסך: הבנייה הייתה מצליחה, אבל המשתמש לא היה
      // רואה דבר במשך דקות.
      final instance = ResponsaInstance.pick(selection.instances);
      if (instance == null) {
        send.send(
          ResponsaBuildProgress.failed(
            ResponsaBuildFailure.notRunning,
            'בר אילן (${installation.displayName}) אינו פעיל. '
            'יש לפתוח אותו ולנסות שוב.',
          ),
        );
        return;
      }
      final version =
          ResponsaInstallationDiscovery.versionFromWindowTitle(
            instance.title,
          ) ??
          installation.version;
      // כל מה שמבדיל בין מחשב למחשב, בשורה אחת: מהדורה, התקנה, מופע, וכמה
      // ספרים פתוחים בו (הם מאטים את הקריאה).
      logLine(
        'ResponsaCatalogBuildService: start: edition ${version ?? '?'}, '
        '${installation.installPath} (${installation.source}), '
        'pid ${instance.pid} "${instance.title}", '
        '${instance.openWindows} open book windows',
      );
      final automation = ResponsaAutomation(
        pid: instance.pid,
        profile: ResponsaVersionProfile.forVersion(version),
      )..cancelled = cancelled;

      // עץ הקטלוג יושב בדיאלוג העיון; צריך לפתוח אותו כדי להגיע אליו.
      final dialog = automation.ensureCitationDialog(
        ResponsaDeadline(const Duration(seconds: 60)),
      );
      final tree =
          ResponsaTreeReader.findCatalogTree(dialog.hwnd) ??
          ResponsaTreeReader.findCatalogTree(dialog.container);
      if (tree == null) {
        send.send(
          const ResponsaBuildProgress.failed(
            ResponsaBuildFailure.treeNotFound,
            'רשימת הספרים לא נמצאה בחלון "עיון" של בר אילן.',
          ),
        );
        return;
      }

      // השלמת המחברים: רק כשיש מאיפה, ורק לרשימה של ההתקנה הזו.
      ResponsaAuthorTable? authors;
      Set<String>? paths;
      if (request.authorsOnly) {
        final refusal = ResponsaCatalogWriter.authorsFillRefusal(
          request.targetPath,
          installation,
        );
        if (refusal != null) {
          send.send(
            ResponsaBuildProgress.failed(
              ResponsaBuildFailure.notSupported,
              refusal,
            ),
          );
          return;
        }
        authors = _authorsFor(installation, automation, dialog);
        if (authors.authorCount == 0) {
          ResponsaCatalogWriter.markAuthorsUnavailable(request.targetPath);
          send.send(
            const ResponsaBuildProgress.failed(
              ResponsaBuildFailure.notSupported,
              'בבר אילן שבמחשב לא נמצאה רשימת המחברים.',
            ),
          );
          return;
        }
        paths = ResponsaCatalogWriter.ancestorPaths(request.targetPath);
        logLine(
          'ResponsaCatalogBuildService: authors only: ${authors.authorCount} '
          'authors (${authors.source}), ${paths.length} paths to open',
        );
      }

      var fromSection = request.fromSection;
      String? resumed;
      // קריאה שלא הסתיימה (ביטול, סגירה, כיבוי) ממשיכה מהחלק האחרון שהושלם.
      // אחרי קריסה בתוך אותה בנייה מה שנקרא כבר נמצא ב-`request`.
      final checkpoint = ResponsaBuildCheckpoint(
        File(path.join(path.dirname(request.targetPath), 'build-resume.jsonl')),
      );
      if (!request.authorsOnly && fromSection == 0) {
        if (checkpoint.load(identity) case final saved?) {
          prior = saved.nodes;
          fromSection = saved.sections;
          resumed =
              'ממשיך את הקריאה הקודמת מחלק ${fromSection + 1}: '
              '${prior.length} שורות כבר נקראו.';
          logLine(
            'ResponsaCatalogBuildService: resuming from section '
            '${fromSection + 1} with ${prior.length} rows kept',
          );
        }
      }
      send.send(
        ResponsaBuildProgress(
          stage: ResponsaBuildStage.scanning,
          scannedNodes: prior.length,
          sectionsDone: fromSection,
          notice: resumed,
        ),
      );
      var scanned = prior.length;
      var sections = (done: fromSection, total: 0);
      var waiting = false;
      void report() => send.send(
        ResponsaBuildProgress(
          stage: ResponsaBuildStage.scanning,
          scannedNodes: scanned,
          sectionsDone: sections.done,
          sectionsTotal: sections.total,
          waiting: waiting,
          notice: resumed,
        ),
      );
      final fresh = ResponsaTreeReader.walk(
        pid: instance.pid,
        treeHandle: tree,
        descendInto: ResponsaCatalogBuilder.mayContainBooks,
        descendPath: paths?.contains,
        progressEvery: 2000,
        shouldStop: cancelled,
        patience: const Duration(minutes: 3),
        fromSection: fromSection,
        onSectionRead: request.authorsOnly
            ? null
            : (section, nodes) => checkpoint.save(identity!, section, nodes),
        skip: skipList.forInstallation(installation.installPath, identity),
        onWaiting: (value) {
          waiting = value;
          report();
        },
        onProgress: (count) {
          scanned = prior.length + count;
          report();
        },
        onSection: (done, total) {
          sections = (done: done, total: total);
          report();
        },
      );

      if (cancelled()) {
        send.send(
          const ResponsaBuildProgress.failed(
            ResponsaBuildFailure.cancelled,
            'קריאת רשימת הספרים בוטלה.',
          ),
        );
        return;
      }
      final nodes = prior.isEmpty ? fresh : [...prior, ...fresh];
      // הקריאה הסתיימה: הקריאה הבאה היא מההתחלה.
      if (!request.authorsOnly) checkpoint.clear();

      send.send(
        ResponsaBuildProgress(
          stage: ResponsaBuildStage.classifying,
          scannedNodes: nodes.length,
        ),
      );

      if (authors != null) {
        final filled = ResponsaCatalogWriter.fillAuthors(
          nodes: nodes,
          targetPath: request.targetPath,
          authors: authors,
          bibliography: ResponsaBibliographyReader.forInstallation(
            installation,
          ),
        );
        logLine(
          'ResponsaCatalogBuildService: authors filled: '
          '${filled.matched}/${filled.books} books found in the tree, '
          '${filled.withAuthor} with an author',
        );
        send.send(
          ResponsaBuildProgress(
            stage: ResponsaBuildStage.done,
            scannedNodes: nodes.length,
            books: filled.withAuthor,
          ),
        );
        return;
      }

      final result = ResponsaCatalogWriter.build(
        nodes: nodes,
        fingerprint: ResponsaInstallationDiscovery.fingerprint(installation),
        targetPath: request.targetPath,
        bibliography: ResponsaBibliographyReader.forInstallation(installation),
        authors: _authorsFor(installation, automation, dialog),
      );
      send.send(
        ResponsaBuildProgress(
          stage: ResponsaBuildStage.done,
          scannedNodes: result.scannedNodes,
          books: result.books,
        ),
      );
    } on ResponsaTreeReadException catch (error) {
      logLine('ResponsaCatalogBuildService: $error');
      // "ביטול" בזמן שהקריאה חיכתה לבר אילן עוצר את ההמתנה, והקריאה נראית
      // כמו כשל; המשתמש ביקש לעצור, ולכן זה ביטול.
      if (cancelled()) {
        send.send(
          const ResponsaBuildProgress.failed(
            ResponsaBuildFailure.cancelled,
            'קריאת רשימת הספרים בוטלה.',
          ),
        );
        return;
      }
      // קריסה בפתיחת ספר מסוים: נרשם, ובר אילן יופעל מחדש בלעדיו.
      final culprit = error.culprit;
      final crashes = culprit == null || installPath == null || identity == null
          ? 0
          : skipList.recordCrash(installPath, identity, culprit);
      if (culprit != null && crashes > 0) {
        send.send(
          ResponsaBuildProgress.failed(
            ResponsaBuildFailure.notResponding,
            error.message,
            resume: ResponsaBuildResume(
              section: error.section,
              culprit: culprit,
              nodes: [...prior, ...error.completed],
              crashes: crashes,
            ),
          ),
        );
        return;
      }
      send.send(
        ResponsaBuildProgress.failed(
          error.accessDenied
              ? ResponsaBuildFailure.elevated
              : ResponsaBuildFailure.notResponding,
          error.message,
        ),
      );
    } on ResponsaAutomationException catch (error) {
      logLine('ResponsaCatalogBuildService: $error');
      send.send(
        ResponsaBuildProgress.failed(switch (error.failure) {
          ResponsaFailure.cancelled => ResponsaBuildFailure.cancelled,
          ResponsaFailure.citationDialogNotFound ||
          ResponsaFailure.resultsNotCleared =>
            ResponsaBuildFailure.treeNotFound,
          _ => ResponsaBuildFailure.notResponding,
        }, error.message),
      );
    } catch (error, stackTrace) {
      logLine('ResponsaCatalogBuildService: $error\n$stackTrace');
      send.send(
        ResponsaBuildProgress.failed(
          ResponsaBuildFailure.internal,
          'קריאת רשימת הספרים נכשלה: $error',
        ),
      );
    } finally {
      SetThreadExecutionState(ES_CONTINUOUS);
    }
  }
}

/// המחברים מהארכיון, ואם אין בו — מ"קטלוג ספרים" החי
/// ([ResponsaAuthorCatalogReader]), שעובד בכל מהדורה איך שהקבצים בנויים.
/// בר אילן כבר פתוח, וחלון העיון כבר מוצג.
ResponsaAuthorTable _authorsFor(
  ResponsaInstallation installation,
  ResponsaAutomation automation,
  DiscoveredDialog dialog,
) {
  final fromFiles = ResponsaAuthorTableReader.forInstallation(installation);
  if (fromFiles.authorCount > 0) return fromFiles;
  final live = ResponsaAuthorCatalogReader.read(
    automation: automation,
    citationDialog: dialog,
  );
  return live.isEmpty
      ? fromFiles
      : ResponsaAuthorTable.fromCatalog(live, source: 'dialog');
}

class _BuildRequest {
  final SendPort? port;
  final String targetPath;
  final int cancelFlagAddress;

  /// מאיזה ענף עליון לקרוא, ומה כבר נקרא לפניו (אחרי קריסה של בר אילן).
  final int fromSection;
  final List<ResponsaTreeNode> prior;
  final bool authorsOnly;

  const _BuildRequest({
    required this.targetPath,
    required this.cancelFlagAddress,
    this.fromSection = 0,
    this.prior = const [],
    this.authorsOnly = false,
    this.port,
  });

  SendPort get sendPort => port!;

  _BuildRequest withPort(SendPort sendPort) => _BuildRequest(
    targetPath: targetPath,
    cancelFlagAddress: cancelFlagAddress,
    fromSection: fromSection,
    prior: prior,
    authorsOnly: authorsOnly,
    port: sendPort,
  );
}
