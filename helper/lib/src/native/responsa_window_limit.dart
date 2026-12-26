/// מגבלת החלונות של בר אילן. המספר נקבע בהגדרות התוכנה ("מספר מקסימלי של
/// חלונות טקסט" / "חלונות תוצאות") ושונה בין מחשבים ומהדורות (נמדד 20 ב-CD25,
/// ומשתמש הגדיר 33 ויכול להגדיר 200), ולכן אין בקוד שום סף: כשאין מקום, בר
/// אילן מציג הודעה, ורק אז נסגר חלון אחד ([windowToClose]).
library;

/// איזה סוג חלון נגמר. לכל אחד מגבלה משלו, וסגירת חלון מהסוג השני אינה מפנה
/// מקום.
enum ResponsaWindowKind { text, search, any }

class ResponsaWindowLimit {
  ResponsaWindowLimit._();

  /// `Hebrew.dll`, `English.dll`, `French.dll` של CD25.
  static final RegExp _refusal = RegExp(
    r'חלונות(?<he>\s+טקסט|\s+חיפוש)?\s+רבים\s+מדי'
    r'|too\s+many(?<en>\s+text|\s+search)?\s+windows'
    r'|trop\s+de\s+fenêtres(?<fr>\s+de\s+texte|\s+de\s+recherche)?',
    caseSensitive: false,
  );

  /// הסוג שנגמר לפי הודעה של בר אילן, או `null` כשזו הודעה אחרת.
  static ResponsaWindowKind? kindOf(String message) {
    final match = _refusal.firstMatch(message);
    if (match == null) return null;
    final word =
        (match.namedGroup('he') ??
                match.namedGroup('en') ??
                match.namedGroup('fr') ??
                '')
            .toLowerCase();
    if (word.contains('טקסט') || word.contains('text')) {
      return ResponsaWindowKind.text;
    }
    if (word.contains('חיפוש') ||
        word.contains('search') ||
        word.contains('recherche')) {
      return ResponsaWindowKind.search;
    }
    return ResponsaWindowKind.any;
  }

  /// `נמצאו 2089 תוצאות    1-5`, או `    1-6` של "חיפוש בניסוח חופשי".
  static final RegExp _searchResults = RegExp(
    r'(?:נמצאו|found|trouvé\S*)\s+\d|^\s*\d+\s*-\s*\d+\s*$',
    caseSensitive: false,
  );

  static bool isSearchResults(String title) => _searchResults.hasMatch(title);

  /// כותרת החלון האחד שייסגר, או `null` כשאין מה לסגור. חלון שנסגר הוא קריאה
  /// שהמשתמש איבד, ולכן: חלון שאוצריא פתחה (הישן קודם), ורק כשאין כזה — של
  /// המשתמש, מהתחתון בסדר החלונות (הסביר שלא בשימוש). הפעיל לעולם לא, ולא
  /// חלון בלי כותרת (`windowText` מחזיר '' גם לחלון שלא ענה).
  static String? windowToClose({
    required List<String> titles,
    required List<String> opened,
    required String? active,
    required ResponsaWindowKind kind,
  }) {
    bool fits(String title) =>
        title.isNotEmpty &&
        title != active &&
        switch (kind) {
          ResponsaWindowKind.text => !isSearchResults(title),
          ResponsaWindowKind.search => isSearchResults(title),
          ResponsaWindowKind.any => true,
        };
    final present = titles.toSet();
    for (final title in opened) {
      if (present.contains(title) && fits(title)) return title;
    }
    for (final title in titles.reversed) {
      if (fits(title)) return title;
    }
    return null;
  }
}
