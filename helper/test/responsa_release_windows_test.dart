import 'package:responsa_helper/src/native/responsa_window_limit.dart';
import 'package:test/test.dart';

/// מתי נסגר חלון בבר אילן, ואיזה. דיווח משתמש (23.11.2026): "כל פעם שפותחים
/// ספר בבר אילן דרך אוצריא זה דורס חלונות שכבר היו פתוחים בלי סיבה", ו-issue 7:
/// מגבלת החלונות היא הגדרה של המשתמש בבר אילן (33, ואפשר גם 200). לכן אין סף
/// בקוד: סוגרים חלון אחד, ורק אחרי שבר אילן עצמו הודיע שאין מקום.
void main() {
  group('הודעת הסירוב של בר אילן', () {
    test('עברית: טקסט, חיפוש וכללי (הנוסח מ-Hebrew.dll)', () {
      expect(
        ResponsaWindowLimit.kindOf(
          'פתחת חלונות טקסט רבים מדי. לקבלת חלון חדש סגור אחד מהחלונות.',
        ),
        ResponsaWindowKind.text,
      );
      expect(
        ResponsaWindowLimit.kindOf(
          'פתחת חלונות חיפוש רבים מדי. לקבלת חלון חדש סגור אחד מהחלונות.',
        ),
        ResponsaWindowKind.search,
      );
      expect(
        ResponsaWindowLimit.kindOf(
          'פתחת חלונות רבים מדי. לקבלת חלון חדש סגור אחד מהחלונות.',
        ),
        ResponsaWindowKind.any,
      );
    });

    test('אנגלית וצרפתית', () {
      expect(
        ResponsaWindowLimit.kindOf(
          'You opened too many text windows. Close one window and retry.',
        ),
        ResponsaWindowKind.text,
      );
      expect(
        ResponsaWindowLimit.kindOf(
          'You opened too many search windows. Close one window and retry.',
        ),
        ResponsaWindowKind.search,
      );
      expect(
        ResponsaWindowLimit.kindOf(
          'Vous avez ouvert trop de fenêtres de texte. Fermez une fenêtre.',
        ),
        ResponsaWindowKind.text,
      );
      expect(
        ResponsaWindowLimit.kindOf(
          'Vous avez ouvert trop de fenêtres de recherche. Fermez en une.',
        ),
        ResponsaWindowKind.search,
      );
      expect(
        ResponsaWindowLimit.kindOf('Vous avez ouvert trop de fenêtres.'),
        ResponsaWindowKind.any,
      );
    });

    test('הודעה אחרת אינה סירוב', () {
      for (final message in [
        'לא נמצאו תוצאות',
        'Too many open files; cannot open file',
        'הביטוי לא נמצא בהמשך הקטע',
        '',
      ]) {
        expect(ResponsaWindowLimit.kindOf(message), isNull, reason: message);
      }
    });
  });

  group('איזה חלון נסגר', () {
    const results = 'נמצאו 2089 תוצאות    1-5';

    String? close(
      List<String> titles, {
      List<String> opened = const [],
      String? active,
      ResponsaWindowKind kind = ResponsaWindowKind.text,
    }) => ResponsaWindowLimit.windowToClose(
      titles: titles,
      opened: opened,
      active: active,
      kind: kind,
    );

    test('הישן ביותר שאוצריא פתחה', () {
      expect(close(['א', 'ב', 'ג'], opened: ['ב', 'ג']), 'ב');
    });

    test('בלי חלון של אוצריא: התחתון בסדר החלונות', () {
      expect(close(['א', 'ב', 'ג']), 'ג');
    });

    test('החלון הפעיל אינו נסגר גם כשפתחה אותו אוצריא', () {
      expect(close(['א', 'ב'], opened: ['א', 'ב'], active: 'א'), 'ב');
      expect(close(['א'], opened: ['א'], active: 'א'), isNull);
    });

    test('חלון שאוצריא פתחה והמשתמש כבר סגר אינו נספר', () {
      expect(close(['א', 'ב'], opened: ['נסגר', 'ב']), 'ב');
    });

    test('כותרת ריקה לעולם אינה נסגרת', () {
      expect(close(['א', ''], opened: ['']), 'א');
      expect(close(['']), isNull);
    });

    test('חסר מקום לטקסט: חלון תוצאות אינו נסגר', () {
      expect(close(['א', results], opened: [results]), 'א');
      expect(close([results]), isNull);
    });

    test('חסר מקום לחיפוש: רק חלון תוצאות נסגר', () {
      const free = '    1-6';
      expect(
        close(['א', results], opened: ['א'], kind: ResponsaWindowKind.search),
        results,
      );
      expect(close([free, 'א'], kind: ResponsaWindowKind.search), free);
      expect(close(['א', 'ב'], kind: ResponsaWindowKind.search), isNull);
    });

    test('הודעה כללית: כל סוג', () {
      expect(close(['א', results], kind: ResponsaWindowKind.any), results);
    });
  });
}
