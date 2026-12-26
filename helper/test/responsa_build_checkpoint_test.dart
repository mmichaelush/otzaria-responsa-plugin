import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:responsa_helper/src/native/responsa_build_checkpoint.dart';
import 'package:responsa_helper/src/native/responsa_tree_reader.dart';
import 'package:test/test.dart';

/// דיווח 0.8.1: לילה שלם של קריאה, "חלק 8 מתוך 22", ומה שנקרא אבד. כל חלק
/// שהושלם נשמר, והקריאה הבאה של אותה התקנה ממשיכה ממנו.
void main() {
  late Directory root;
  late File file;
  late ResponsaBuildCheckpoint checkpoint;
  const identity = '{"responsa_version":"34"}';

  setUp(() {
    root = Directory.systemTemp.createTempSync('responsa_resume');
    file = File(p.join(root.path, 'build-resume.jsonl'));
    checkpoint = ResponsaBuildCheckpoint(file);
  });
  tearDown(() => root.deleteSync(recursive: true));

  ResponsaTreeNode node(
    List<String> path, {
    int param = 0,
    int childCount = 0,
    bool skipped = false,
  }) => ResponsaTreeNode(
    name: path.last,
    param: param,
    level: path.length - 1,
    path: path.join(ResponsaTreeReader.pathSeparator),
    childCount: childCount,
    skipped: skipped,
  );

  final first = [
    node(['תנ"ך'], param: 7, childCount: 1),
    node(['תנ"ך', 'בראשית'], childCount: 1),
    node(['תנ"ך', 'בראשית', 'פרק א'], param: 4000000000),
  ];
  final second = [
    node(['חז"ל'], childCount: 2),
    node(['חז"ל', 'משנה'], skipped: true, childCount: 63),
    node(['חז"ל', 'תוספתא']),
  ];

  List<Object> fields(List<ResponsaTreeNode> nodes) => [
    for (final n in nodes)
      '${n.path}|${n.name}|${n.param}|${n.level}|${n.childCount}|${n.skipped}',
  ];

  test('אין מה להמשיך', () {
    expect(checkpoint.load(identity), isNull);
  });

  test('חלקים שהושלמו חוזרים כפי שנקראו', () {
    checkpoint.save(identity, 0, first);
    checkpoint.save(identity, 1, second);
    final saved = checkpoint.load(identity)!;
    expect(saved.sections, 2);
    expect(fields(saved.nodes), fields([...first, ...second]));
  });

  test('התקנה אחרת אינה ממשיכה קריאה של קודמתה', () {
    checkpoint.save(identity, 0, first);
    expect(checkpoint.load('{"responsa_version":"35"}'), isNull);
  });

  test('קריאה חדשה מההתחלה מחליפה את הישנה', () {
    checkpoint.save(identity, 0, first);
    checkpoint.save(identity, 1, second);
    checkpoint.save(identity, 0, second);
    final saved = checkpoint.load(identity)!;
    expect(saved.sections, 1);
    expect(fields(saved.nodes), fields(second));
  });

  test('שורה קטועה (כיבוי באמצע כתיבה) נזרקת, וההמשך נכתב אחריה', () {
    checkpoint.save(identity, 0, first);
    file.writeAsStringSync('{"section":1,"nodes":[["ח', mode: FileMode.append);
    expect(checkpoint.load(identity)!.sections, 1);
    checkpoint.save(identity, 1, second);
    expect(checkpoint.load(identity)!.sections, 2);
  });

  test('קריאה ישנה מחודש אינה ממשיכה', () {
    checkpoint.save(identity, 0, first);
    final later = DateTime.now().add(const Duration(days: 31));
    expect(checkpoint.load(identity, now: later), isNull);
  });

  test('אחרי clear אין מה להמשיך', () {
    checkpoint.save(identity, 0, first);
    checkpoint.clear();
    expect(checkpoint.load(identity), isNull);
    expect(file.existsSync(), isFalse);
  });
}
