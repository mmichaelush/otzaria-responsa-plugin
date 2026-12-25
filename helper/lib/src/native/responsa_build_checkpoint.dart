import 'dart:convert';
import 'dart:io';

import 'package:responsa_helper/src/log.dart';
import 'package:responsa_helper/src/native/responsa_tree_reader.dart';

/// מה שכבר נקרא בקריאת רשימת הספרים שלא הסתיימה: כל חלק ראשי שהושלם, כדי
/// שביטול, סגירת בר אילן או כיבוי המחשב לא יתחילו מההתחלה (במחשב איטי קריאה
/// אורכת שעות). שורה ראשונה: ההתקנה ומתי התחילה; אחריה שורה לכל חלק. נכתב
/// ונקרא באיזולט הקריאה, וכשל בכתיבה אינו מכשיל את הקריאה.
class ResponsaBuildCheckpoint {
  ResponsaBuildCheckpoint(this.file);

  final File file;

  /// אחרי זמן כזה קוראים מחדש: המשתמש לא חוזר לקריאה מלפני חודשים.
  static const Duration maxAge = Duration(days: 30);

  /// [sections] = כמה חלקים ראשיים כבר נקראו, ו-[nodes] צמתיהם לפי הסדר.
  /// `null` כשאין מה להמשיך (אין קובץ, התקנה אחרת, ישן).
  ({int sections, List<ResponsaTreeNode> nodes})? load(
    String identity, {
    DateTime? now,
  }) {
    try {
      if (!file.existsSync()) return null;
      final lines = const LineSplitter().convert(file.readAsStringSync());
      if (lines.isEmpty) return null;
      final header = jsonDecode(lines.first) as Map<String, Object?>;
      final started = DateTime.parse(header['started']! as String);
      if (header['identity'] != identity ||
          (now ?? DateTime.now()).difference(started) > maxAge) {
        return null;
      }
      final nodes = <ResponsaTreeNode>[];
      var sections = 0;
      for (final line in lines.skip(1)) {
        final section = _section(line, sections);
        if (section == null) break;
        nodes.addAll(section);
        sections++;
      }
      // שורה שנקטעה (כיבוי באמצע כתיבה): הבאות אחריה לא היו נקראות.
      if (sections + 1 < lines.length) {
        file.writeAsStringSync('${lines.take(sections + 1).join('\n')}\n');
      }
      return sections == 0 ? null : (sections: sections, nodes: nodes);
    } catch (error) {
      logLine('ResponsaBuildCheckpoint: cannot read ${file.path}: $error');
      return null;
    }
  }

  /// צמתי החלק [index], או `null` כשהשורה אינה החלק הזה בשלמותו.
  static List<ResponsaTreeNode>? _section(String line, int index) {
    try {
      final json = jsonDecode(line) as Map<String, Object?>;
      if (json['section'] != index) return null;
      final names = <String>[];
      return [
        for (final entry in json['nodes']! as List)
          _node(entry as List<Object?>, names),
      ];
    } on FormatException {
      return null;
    }
  }

  /// `[name, param, level, childCount, 1 כשדולג]`. הנתיב נבנה מהאבות.
  static ResponsaTreeNode _node(List<Object?> entry, List<String> names) {
    final name = entry[0]! as String;
    final level = entry[2]! as int;
    names
      ..length = level
      ..add(name);
    return ResponsaTreeNode(
      name: name,
      param: entry[1]! as int,
      level: level,
      path: names.join(ResponsaTreeReader.pathSeparator),
      childCount: entry[3]! as int,
      skipped: entry.length > 4,
    );
  }

  /// מוסיף את החלק [section]. חלק 0 פותח קובץ חדש.
  void save(String identity, int section, List<ResponsaTreeNode> nodes) {
    try {
      final line = jsonEncode({
        'section': section,
        'nodes': [
          for (final node in nodes)
            [
              node.name,
              node.param,
              node.level,
              node.childCount,
              if (node.skipped) 1,
            ],
        ],
      });
      if (section == 0) {
        final header = jsonEncode({
          'identity': identity,
          'started': DateTime.now().toIso8601String(),
        });
        file.writeAsStringSync('$header\n$line\n', flush: true);
      } else if (file.existsSync()) {
        file.writeAsStringSync('$line\n', mode: FileMode.append, flush: true);
      }
    } catch (error) {
      logLine('ResponsaBuildCheckpoint: cannot write ${file.path}: $error');
    }
  }

  void clear() {
    try {
      if (file.existsSync()) file.deleteSync();
    } catch (error) {
      logLine('ResponsaBuildCheckpoint: cannot delete ${file.path}: $error');
    }
  }
}
