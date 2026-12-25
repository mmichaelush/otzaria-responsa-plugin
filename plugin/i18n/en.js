// מילון אנגלית. המפתחות הם מחרוזות המקור בעברית, כפי שהן בקוד; בדיקת
// test/i18n.test.js נכשלת על מפתח חסר, מפתח שאינו בשימוש או משתנה שאבד.
(function (root) {
  'use strict';

  root.RESPONSA_TRANSLATIONS = root.RESPONSA_TRANSLATIONS || {};
  root.RESPONSA_TRANSLATIONS.en = {
    // ---- בקר
    'הקריאה נכשלה.': 'Reading the book list failed.',
    'לא נמצאו ספרים': 'No books found',
    'קריאת רשימת הספרים התחילה': 'Reading the book list has started',
    'רשימת ספרי בר אילן מוכנה: {books}': 'The Bar-Ilan book list is ready: {books}',
    'קריאת רשימת הספרים בוטלה': 'Reading the book list was cancelled',
    'ההגדרה לא נשמרה. אפשר לנסות שוב.': 'The setting was not saved. Please try again.',
    'חיפוש בבר אילן': 'Search in Bar-Ilan',
    'בר אילן באוצריא': 'Bar-Ilan in Otzaria',
    'לא ניתן היה ליצור את קיצור הדרך.': 'The shortcut could not be created.',
    '"בר אילן באוצריא" נוסף לתפריט התחל.': '"Bar-Ilan in Otzaria" was added to the Start menu.',
    'קיצור הדרך נוצר בשולחן העבודה.': 'The shortcut was created on the desktop.',
    'פרטי המערכת הועתקו.': 'The system details were copied.',
    'ההעתקה לא הצליחה. אפשר לסמן את הפרטים ולהעתיק ידנית.':
      'Copying failed. You can select the details and copy them manually.',
    'הדיווח נשלח. תודה!': 'The report was sent. Thank you!',
    'הדיווח יישלח כשיהיה חיבור לאינטרנט. תודה!':
      'The report will be sent when you are online. Thank you!',
    'הדיווח לא נשלח. אפשר לנסות שוב מאוחר יותר, או לדווח ב-GitHub: {url}': 'The report was not sent. Please try again later, or report on GitHub: {url}',
    'לא ניתן לפתוח את הדפדפן. הכתובת: {url}': 'The browser could not be opened. The address is: {url}',

    // ---- פרטים לפנייה ולדיווח
    'שירות בר אילן': 'Bar-Ilan service',
    'יומן השירות': 'Service log',
    'פרטי השירות לא התקבלו: {reason}': 'The service details were not received: {reason}',
    'השורה שלמעלה חזרה עוד {count} פעמים, עד {time}': 'The line above repeated {count} more times, until {time}',
    '{lines} השורות שלמעלה חזרו עוד פעם אחת, עד {time}': 'The {lines} lines above repeated once more, until {time}',
    '{lines} השורות שלמעלה חזרו עוד {count} פעמים, עד {time}':
      'The {lines} lines above repeated {count} more times, until {time}',

    // ---- שילוב באוצריא: לחיצה ימנית, דיאלוג החיפוש, הפעלת בר אילן
    'בחיפוש שהגיע מאוצריא אין מילים בעברית.':
      'The search that came from Otzaria has no Hebrew words.',
    'לא כל אפשרויות החיפוש של אוצריא קיימות בבר אילן, ולכן החיפוש כאן קרוב לזה שנשלח ולא זהה לו.':
      'Not every Otzaria search option exists in Bar-Ilan, so this search is close to the one sent, not identical.',
    'המקום בספר לא התקבל מאוצריא. משלימים כאן את המקום, למשל פרק או סימן.':
      'Otzaria did not send the place in the book. Complete the place here, for example a chapter or a section.',
    'שם הספר לא התקבל מאוצריא. כותבים כאן שם ספר ומקום בו.':
      'Otzaria did not send the book name. Write a book name and a place in it here.',
    'איתור המקום בבר אילן':
      'Find this place in Bar-Ilan',
    'המקורות של "{book}", הספר שפתוח באוצריא, ראשונים ברשימה.':
      'Sources from "{book}", the book open in Otzaria, are listed first.',
    'מספר פתוח באוצריא: מסמנים מילה, לוחצים לחיצה ימנית ובוחרים "איתור המקום בבר אילן". המקום של השורה המסומנת נכתב כאן ונפתח בבר אילן.':
      'From a book open in Otzaria: select a word, right-click and choose "Find this place in Bar-Ilan" (איתור המקום בבר אילן). The place of the selected line is filled in here and opened in Bar-Ilan.',
    'בר אילן בדיאלוג החיפוש':
      'Bar-Ilan in the search dialog',
    'בדיאלוג החיפוש של אוצריא, תחת "אפשרויות נוספות", יופיע המתג "חיפוש בבר אילן במקום באוצריא". כשהוא דלוק, החיפוש נשלח לבר אילן במקום לאוצריא, ולשונית התוסף נפתחת. בנוסף, בתוצאות של כל חיפוש באוצריא (גם כשאין תוצאות) יופיע הכפתור "להמשיך בבר אילן", שמעביר אליו את אותו חיפוש.':
      'The Otzaria search dialog will show, under "More options" (אפשרויות נוספות), the switch "Search in Bar-Ilan instead of Otzaria" (חיפוש בבר אילן במקום באוצריא). When it is on, the search goes to Bar-Ilan instead of Otzaria, and the plugin tab opens. In addition, the results of every Otzaria search (even when there are none) show the button "Continue in Bar-Ilan" (להמשיך בבר אילן), which passes the same search to Bar-Ilan.',
    'כדי להפעיל: הגדרות אוצריא ← כלים ← בר אילן ← "ניהול הרשאות" ← הדליקו "רכיבים בחלון החיפוש".':
      'To turn it on: Otzaria settings → Tools (כלים) → Bar-Ilan (בר אילן) → Manage permissions (ניהול הרשאות) → turn on "Search window components" (רכיבים בחלון החיפוש).',
    'הפעלת בר אילן כשהוא סגור':
      'Start Bar-Ilan when it is closed',
    'לפני פתיחת ספר, חיפוש או איתור מקום, התוסף מפעיל את בר אילן אם הוא סגור. כשהמתג כבוי, פותחים את בר אילן בעצמכם קודם. חל גם על הלחיצה הימנית ועל מסך הספרייה.':
      'Before opening a book, searching or finding a place, the plugin starts Bar-Ilan if it is closed. When this is off, open Bar-Ilan yourself first. This also applies to the right-click menu and the library screen.',
    'שירות בר אילן שבמחשב ישן ואינו מכיר את ההגדרה הזו, ולכן בר אילן תמיד מופעל. כדאי להוריד את הגרסה החדשה.':
      'The Bar-Ilan service on this computer is old and does not know this setting, so Bar-Ilan is always started. Downloading the new version is recommended.',
    'דיאלוג החיפוש':
      'Search dialog',

    'לספר הזה אין שם בעברית, ובבר אילן מחפשים לפי שם בעברית. כותבים כאן שם ספר ומקום בו.':
      'This book has no Hebrew name, and Bar-Ilan looks books up by their Hebrew name. Write a book name and a place in it here.',

    // ---- תוויות ומספרים
    'ספר אחד': 'one book',
    '{count} ספרים': '{count} books',
    'נמצא ספר אחד': 'One book found',
    'נמצאו {count} ספרים': '{count} books found',
    'קריאת הרשימה מחדש לא הושלמה: {reason}': 'Re-reading the list did not finish: {reason}',
    'קריאת הרשימה מחדש לא הושלמה.': 'Re-reading the list did not finish.',
    'הרשימה הקודמת נשארה בשימוש.': 'The previous list is still in use.',
    'רשימת הספרים נקראה מהתקנה אחרת של בר אילן, ולכן ייתכן שחלק מהספרים לא ייפתחו. מומלץ לקרוא אותה מחדש.':
      'The book list was read from a different Bar-Ilan installation, so some books may not open. Reading it again is recommended.',
    'רשימת הספרים נקראה בגרסה קודמת של התוסף, שהחמיצה כמה מאות ספרים (עד גרסה 0.6.5). אין חובה לקרוא מחדש: הרשימה הנוכחית ממשיכה לעבוד, ואין צורך שהנתיבים של בר אילן ישתנו. הקריאה לוקחת כמה דקות, ורק היא מוסיפה את הספרים שחסרו.':
      'The book list was read by an older version of the plugin, which missed a few hundred books (up to version 0.6.5). Reading it again is optional: the current list keeps working, and the Bar-Ilan paths do not need to change. Reading takes a few minutes, and only it adds the missing books.',
    'קורא את רשימת הספרים מבר אילן…': 'Reading the book list from Bar-Ilan…',
    'מסדר את הספרים לפי קטגוריות…': 'Sorting the books into categories…',
    'מכין את בר אילן…': 'Preparing Bar-Ilan…',
    'נקראו {count} שורות מהעץ של בר אילן (קטגוריות, ספרים ופרקים)':
      '{count} rows of the Bar-Ilan tree read (categories, books and chapters)',
    'נקראו {count} מתוך כ-{total} שורות בעץ של בר אילן (קטגוריות, ספרים ופרקים)':
      '{count} of about {total} rows of the Bar-Ilan tree read (categories, books and chapters)',
    'חלק {done} מתוך {total}': 'Part {done} of {total}',
    'נקראו {count} שורות בעץ של בר אילן': '{count} rows of the Bar-Ilan tree read',
    'פחות מדקה': 'less than a minute left',
    'נותרה כדקה': 'about a minute left',
    'נותרו כ-{count} דקות': 'about {count} minutes left',

    // ---- שגיאות לפי קוד
    'שירות בר אילן אינו פועל במחשב. אם הוא לא מותקן, יש להתקין אותו.':
      'The Bar-Ilan service is not running on this computer. If it is not installed, please install it.',
    'לתוסף אין הרשאה לגשת לשירות המקומי.': 'The plugin is not allowed to reach the local service.',
    'אוצריא עסוקה כרגע. אפשר לנסות שוב בעוד רגע.': 'Otzaria is busy right now. Please try again in a moment.',
    'השירות לא הגיב בזמן. ייתכן שבר אילן עסוק; אפשר לנסות שוב.':
      'The service did not answer in time. Bar-Ilan may be busy; please try again.',
    'החיבור לשירות נקטע. אפשר לנסות שוב.': 'The connection to the service was lost. Please try again.',
    'בר אילן עסוק כרגע בפעולה אחרת. אפשר לנסות שוב בעוד רגע.':
      'Bar-Ilan is busy with another action. Please try again in a moment.',
    'בר אילן (פרויקט השו"ת) אינו מותקן במחשב הזה.':
      'Bar-Ilan (the Responsa Project) is not installed on this computer.',
    'בר אילן אינו פעיל ולא ניתן היה להפעיל אותו. יש לפתוח אותו ולנסות שוב.':
      'Bar-Ilan is not running and could not be started. Please open it and try again.',
    'רשימת הספרים של בר אילן עוד לא נקראה.': 'The Bar-Ilan book list has not been read yet.',
    'הספר לא נמצא ברשימה. ייתכן שהרשימה נקראה מחדש מאז; יש לחפש שוב.':
      'The book is not in the list. The list may have been read again since; please search again.',
    'בר אילן לא זיהה את הספר. אפשר לקרוא את רשימת הספרים מחדש ולנסות שוב.':
      'Bar-Ilan did not recognize the book. You can read the book list again and retry.',
    'בר אילן פתח ספר אחר, והפתיחה בוטלה.': 'Bar-Ilan opened a different book, so the action was cancelled.',
    'בבר אילן פתוחים חלונות רבים מדי. יש לסגור בו כמה חלונות ולנסות שוב.':
      'Too many windows are open in Bar-Ilan. Please close some of them and try again.',
    'בר אילן לא פתח את החלון הדרוש. ייתכן שחלון אחר בו ממתין לתשובה.':
      'Bar-Ilan did not open the needed window. Another window in it may be waiting for an answer.',
    'בר אילן לא הגיב בזמן. ייתכן שהוא עסוק או ממתין לתשובה בחלון אחר.':
      'Bar-Ilan did not respond in time. It may be busy or waiting for an answer in another window.',
    'השירות הזה שייך למשתמש Windows אחר שמחובר למחשב.':
      'This service belongs to another Windows user signed in to this computer.',
    'הבקשה לשירות לא הייתה תקינה.': 'The request to the service was not valid.',
    'הפעולה נכשלה. אפשר לנסות שוב.': 'The action failed. Please try again.',

    // ---- חיפוש בבר אילן
    'החיפוש כלל רק את תחילת הטקסט שסומן.': 'Only the beginning of the selected text was searched.',
    'בר אילן מצא {count} תוצאות עבור "{query}".': 'Bar-Ilan found {count} results for "{query}".',
    'החיפוש "{query}" הוצג בבר אילן.': 'The search "{query}" is shown in Bar-Ilan.',
    'בר אילן לא ביצע את החיפוש: {reason}': 'Bar-Ilan did not run the search: {reason}',
    'בר אילן לא ביצע את החיפוש. הסיבה מוצגת בחלון של בר אילן.':
      'Bar-Ilan did not run the search. The reason is shown in the Bar-Ilan window.',
    'החיפוש נשלח לבר אילן.': 'The search was sent to Bar-Ilan.',

    // ---- פס עליון
    'מהדורה {version}': 'edition {version}',
    'קורא מחדש…': 'reading again…',
    'קורא את רשימת הספרים…': 'Reading the book list…',
    'נדרשת התקנה': 'Installation needed',
    'נדרשת הרשאה': 'Permission needed',
    'נדרשת הכנה חד-פעמית': 'One-time setup needed',

    // ---- מנוע
    'הספר': 'The book',
    '"{title}" נפתח בבר אילן. אם החלון לא הופיע, הוא בשורת המשימות.':
      '"{title}" opened in Bar-Ilan. If the window did not appear, it is in the taskbar.',
    '"{title}" נפתח בבר אילן': '"{title}" opened in Bar-Ilan',

    // ---- הגדרות
    'סגירה': 'Close',
    'ספרי בר אילן בחיפוש הספרייה': 'Bar-Ilan books in library search',
    'ספרי בר אילן יופיעו בתוצאות "איתור ספר או מחבר" במסך הספרייה של אוצריא, ולחיצה עליהם תפתח אותם בבר אילן.':
      'Bar-Ilan books appear in the "Find a book or author" (איתור ספר או מחבר) results of the Otzaria library, and clicking one opens it in Bar-Ilan.',
    'חיפוש בבר אילן בלחיצה ימנית':
      'Search in Bar-Ilan from the right-click menu',
    'בספר פתוח מסמנים מילה ולוחצים לחיצה ימנית: "חיפוש בבר אילן" מחפש את הטקסט המסומן בבר אילן.':
      'In an open book, select a word and right-click: "Search in Bar-Ilan" (חיפוש בבר אילן) searches for the selected text in Bar-Ilan.',
    'איתור מקום בלחיצה ימנית':
      'Find a place from the right-click menu',
    'בספר פתוח מסמנים מילה ולוחצים לחיצה ימנית: "איתור המקום בבר אילן" פותח בבר אילן את המקום של השורה המסומנת.':
      'In an open book, select a word and right-click: "Find this place in Bar-Ilan" (איתור המקום בבר אילן) opens the place of the selected line in Bar-Ilan.',
    'קיצור מקלדת: {shortcut}. אפשר לשנות אותו בהגדרות אוצריא ← קיצורי מקשים.':
      'Keyboard shortcut: {shortcut}. You can change it in Otzaria settings → Keyboard shortcuts.',
    'כדי להפעיל: הגדרות אוצריא ← כלים ← בר אילן ← "ניהול הרשאות" ← הדליקו "פריטים בתפריט הטקסט".':
      'To turn it on: Otzaria settings → Tools (כלים) → Bar-Ilan (בר אילן) → Manage permissions (ניהול הרשאות) → turn on "Items in the text menu" (פריטים בתפריט הטקסט).',
    'כדי להפעיל: הגדרות אוצריא ← כלים ← בשורה של "בר אילן" לוחצים על "ניהול הרשאות" (סמל מגן) ← מדליקים את "הוספת רכיבים לתוכנה".':
      'To turn it on: Otzaria settings → Tools (כלים) → on the "Bar-Ilan" (בר אילן) row, click "Manage permissions" (ניהול הרשאות, a shield icon) → turn on "Add components to the app" (הוספת רכיבים לתוכנה).',
    '"חיפוש בבר אילן" בלחיצה ימנית, וספרי בר אילן בחיפוש הספרייה, דורשים הרשאה אחת שכבויה עכשיו.':
      '"Search in Bar-Ilan" on right-click, and Bar-Ilan books in library search, need one permission that is off right now.',
    '{count} ספרים ברשימה': '{count} books in the list',
    'הרשימה עוד לא נקראה': 'The list has not been read yet',
    'נקראה ב-{date}': 'read on {date}',
    'מהדורת בר אילן: {version}': 'Bar-Ilan edition {version}',
    'רשימת הספרים': 'Book list',
    'קריאה מחדש': 'Read again',
    'כשהותקנה מהדורה חדשה של בר אילן, או כשספר מסוים לא נפתח. לוקח כמה דקות, והרשימה הקיימת נשארת בשימוש עד שהחדשה מוכנה.':
      'When a new Bar-Ilan edition was installed, or when a book does not open. It takes a few minutes, and the current list stays in use until the new one is ready.',
    'קיצור דרך בשולחן העבודה': 'Desktop shortcut',
    'לחיצה כפולה עליו פותחת את אוצריא ישר בלשונית בר אילן.':
      'Double-clicking it opens Otzaria directly in the Bar-Ilan tab.',
    'יצירה': 'Create',
    'תפריט התחל': 'Start menu',
    'מוסיף את "בר אילן באוצריא" לתפריט התחל של Windows.': 'Adds "Bar-Ilan in Otzaria" to the Windows Start menu.',
    'הוספה': 'Add',
    'כמו באוצריא': 'Same as Otzaria',
    'שילוב באוצריא': 'Otzaria integration',
    'כל מה שהתוסף מוסיף לאוצריא עצמה, ואיך מכבים כל אחד.':
      'Everything the plugin adds to Otzaria itself, and how to turn each one off.',
    'למחוק מאוצריא את {count} ההערות שהועתקו? בבר אילן לא נמחק דבר, והערות ששיניתם באוצריא יישארו.':
      'Delete the {count} copied notes from Otzaria? Nothing is deleted in Bar-Ilan, and notes you edited in Otzaria stay.',
    'כן, למחוק מאוצריא': 'Yes, delete from Otzaria',
    'חזרה': 'Back',
    '{count} הערות לא נבדקו או לא נמחקו, ונשארו ברשימת ההעתקות. אפשר לנסות שוב.':
      '{count} notes were not checked or not deleted, and remain in the list of copies. You can try again.',
    'רענון': 'Refresh',
    'בדיקה מחדש': 'Check again',
    'בדיקת ההערות נכשלה': 'Checking the notes failed',
    'קריאת יומן הייבוא נכשלה': 'Reading the import record failed',
    'הייבוא נעצר': 'The import stopped',
    'ביטול הייבוא נכשל': 'Undoing the import failed',
    'ההערות נמחקו, אך הרישום שלהן לא התעדכן.': 'The notes were deleted, but their record was not updated.',
    'תכנים מבר אילן': 'Content from Bar-Ilan',
    'מידע מבר אילן שהתוסף מציג בתוך אוצריא. ביוגרפיה נקראת רק בלחיצה על הכפתור, והערות רק כשפותחים את הלשונית.':
      'Information from Bar-Ilan that the plugin shows inside Otzaria. A biography is read only when you press its button, and notes only when you open the tab.',
    'ביוגרפיות בפרטי ספר': 'Biographies in book details',
    'בפרטי ספר מופיע הכפתור "ביוגרפיה". לחיצה עליו פותחת את בר אילן ברקע, קוראת ממנה את המאמר על אותו חיבור ומציגה אותו כאן, מאמר אחד בכל פעם. כשהמתג כבוי, אין כפתור והתוסף אינו קורא ביוגרפיות.':
      'Book details show a "Biography" button. Pressing it opens Bar-Ilan in the background, reads its article about that work and shows it here, one article at a time. When the switch is off there is no button and the plugin does not read biographies.',
    'שירות בר אילן שבמחשב ישן ואינו מכיר ביוגרפיות, ולכן הכפתור לא יופיע. כדאי להוריד את הגרסה החדשה.':
      'The Bar-Ilan service on this computer is old and does not support biographies, so the button will not appear. Download the new version.',
    'הערות אישיות מבר אילן': 'Personal notes from Bar-Ilan',
    'מוסיף את הלשונית "הערות": רשימת ההערות שכתבתם בבר אילן, ואפשרות להעתיק אותן לאוצריא, עם סימון "יובא מבר אילן". שום דבר לא נכתב באוצריא בלי שתאשרו. כשהמתג כבוי, הלשונית נעלמת והתוסף אינו קורא את ההערות.':
      'Adds the "Notes" tab: the list of notes you wrote in Bar-Ilan, and the option to copy them to Otzaria, marked "יובא מבר אילן". Nothing is written to Otzaria without your approval. When off, the tab disappears and the plugin does not read the notes.',
    'תצוגה ושפה': 'Display and language',
    'שפת התוסף': 'Plugin language',
    'גופן': 'Font',
    'טקסט': 'Text',
    'איתור': 'Locate',
    'הגופן של התוסף. "כמו באוצריא" הוא גופן הממשק שנבחר בהגדרות אוצריא.':
      'The plugin font. "Same as Otzaria" is the interface font chosen in the Otzaria settings.',
    'גודל תצוגה': 'Display size',
    'מגדיל או מקטין את כל מה שבלשונית: טקסט, כפתורים ורשימות.':
      'Makes everything in the tab larger or smaller: text, buttons and lists.',
    'דוד': 'David',
    'פרנק-רוהל': 'Frank Ruhl',
    'טעמי אשכנז': 'Taamey Ashkenaz',
    'כתר': 'Keter',
    'שופר': 'Shofar',
    'נוטו': 'Noto',
    'טינוס': 'Tinos',
    'רוביק': 'Rubik',
    'קיצורי דרך': 'Shortcuts',
    'עזרה ותמיכה': 'Help and support',

    // ---- עזרה: מדריך
    'התוסף מחבר את אוצריא לתוכנת פרויקט השו"ת של בר אילן המותקנת במחשב: מוצאים ספר באוצריא, והוא נפתח בבר אילן. התוכנה צריכה להיות מותקנת; היא לא חייבת להיות פתוחה.':
      'The plugin connects Otzaria to the Bar-Ilan Responsa Project installed on this computer: find a book in Otzaria, and it opens in Bar-Ilan. Bar-Ilan has to be installed; it does not have to be open.',
    'ספרי בר אילן במסך הספרייה': 'Bar-Ilan books in the library screen',
    'במסך הספרייה של אוצריא מקלידים בתיבה "איתור ספר או מחבר".':
      'In the Otzaria library, type in the "Find a book or author" (איתור ספר או מחבר) box.',
    'ספרי בר אילן מופיעים בין התוצאות, עם שורה "בר אילן" מתחת לשם.':
      'Bar-Ilan books appear among the results, with a "בר אילן" line under the title.',
    'לחיצה על ספר כזה פותחת אותו בבר אילן.': 'Clicking such a book opens it in Bar-Ilan.',
    'בספר פתוח באוצריא מסמנים מילה או משפט.': 'In a book open in Otzaria, select a word or a sentence.',
    'לוחצים לחיצה ימנית ובוחרים "חיפוש בבר אילן" — או לוחצים {shortcut}.':
      'Right-click and choose "Search in Bar-Ilan", or press {shortcut}.',
    'בר אילן מחפש את הטקסט בכל ספריו ומציג את התוצאות בחלון שלו.':
      'Bar-Ilan searches the text in all its books and shows the results in its own window.',
    'ניקוד, טעמים ופיסוק מוסרים לפני החיפוש; נשלחות עד עשר מילים.':
      'Vowels, cantillation marks and punctuation are removed first; up to ten words are sent.',
    'קריאת רשימת הספרים': 'Reading the book list',
    'בפעם הראשונה התוסף קורא את רשימת הספרים מבר אילן — כמה דקות, פעם אחת.':
      'The first time, the plugin reads the book list from Bar-Ilan — a few minutes, once.',

    // ---- עזרה: פתרון בעיות
    'כתוב שצריך להתקין רכיב': 'It says a component must be installed',
    'התוסף צריך את "שירות בר אילן לאוצריא", שמחבר בין שתי התוכנות. לוחצים "הורדת המתקין", פותחים את הקובץ ולוחצים "התקן" ואז "סיים". אין צורך בהרשאות מנהל. אם הרכיב כבר מותקן — הפעלה מחדש של המחשב מפעילה אותו.':
      'The plugin needs the "Bar-Ilan service for Otzaria", which connects the two programs. Click "Download installer", open the file, click "Install" and then "Finish". No administrator rights are needed. If it is already installed, restarting the computer starts it.',
    'כתוב שבר אילן לא נמצא במחשב': 'It says Bar-Ilan was not found',
    'התוסף מחפש את פרויקט השו"ת במקומות ההתקנה הרגילים. אם הוא מותקן, פותחים אותו פעם אחת ואז לוחצים "בדיקה חוזרת".':
      'The plugin looks for the Responsa Project in the usual install locations. If it is installed, open it once and click "Check again".',
    'ספר לא נפתח, או שנפתח ספר אחר': 'A book does not open, or a different book opens',
    'בר אילן שואל "האם ברצונך לחפש בכל המאגרים?"': 'Bar-Ilan asks whether to search all databases',
    'זו שאלה של בר אילן עצמו: החיפוש לא מצא תוצאות במאגרים שנבחרו בו. עונים עליה בחלון של בר אילן.':
      'That is Bar-Ilan’s own question: the search found nothing in the databases selected there. Answer it in the Bar-Ilan window.',
    'בר אילן כותב "נמצאו מעל 32000 תוצאות"': 'Bar-Ilan says "over 32000 results"',
    'החיפוש כללי מדי לבר אילן. מסמנים קטע ארוך או מדויק יותר ומחפשים שוב.':
      'The search is too general for Bar-Ilan. Select a longer or more exact passage and search again.',
    'חלון בר אילן לא עולה לחזית': 'The Bar-Ilan window does not come to the front',
    'ספרי בר אילן לא מופיעים בחיפוש הספרייה': 'Bar-Ilan books do not appear in library search',
    'בר אילן הופעל "כמנהל" ולא מגיב לתוסף': 'Bar-Ilan runs "as administrator" and ignores the plugin',
    'כש-Windows מריץ את בר אילן בהרשאות מנהל, תוכנות רגילות לא יכולות לשלוט בו. סוגרים אותו ופותחים שוב כרגיל.':
      'When Windows runs Bar-Ilan as administrator, regular programs cannot control it. Close it and open it again normally.',

    // ---- עזרה: מצב המערכת
    'כן': 'Yes',
    'לא': 'No',
    'דלוק': 'On',
    'כבוי': 'Off',
    'גרסת אוצריא': 'Otzaria version',
    'לא ידוע': 'Unknown',
    'גרסת התוסף': 'Plugin version',
    'גרסת השירות': 'Service version',
    'לא פועל': 'Not running',
    'בר אילן': 'Bar-Ilan',
    'מותקן': 'Installed',
    'לא נמצא': 'Not found',
    'מיקום ההתקנה': 'Install location',
    'בר אילן פתוח עכשיו': 'Bar-Ilan is open now',
    'עוד לא נקראה': 'Not read yet',
    'חיפוש הספרייה': 'Library search',
    'חיפוש בלחיצה ימנית': 'Right-click search',
    'העתקת הפרטים': 'Copy details',
    'בדיקה חוזרת': 'Check again',
    'בודק…': 'Checking…',

    // ---- אודות ודיווח
    'תיאור הבעיה': 'Problem description',
    'מה ניסיתם לעשות, ומה קרה במקום?': 'What did you try to do, and what happened instead?',
    'חיפוש ספרי פרויקט השו"ת של בר אילן המותקן במחשב, ופתיחתם בבר אילן — מתוך אוצריא.':
      'Find books of the Bar-Ilan Responsa Project installed on this computer and open them in Bar-Ilan, from within Otzaria.',
    'גרסה {version} · מאת מיכאלוש': 'Version {version} · by Michaelush',
    'מדריך למשתמש': 'User guide',
    'הורדת הגרסה האחרונה': 'Download the latest version',
    'דיווח על בעיה': 'Report a problem',
    'שליחת דיווח': 'Send report',
    'שולח…': 'Sending…',
    'איך משתמשים': 'How to use',
    'פתרון בעיות': 'Troubleshooting',
    'מצב המערכת': 'System status',
    'אודות ודיווח': 'About and report',
    'נושאי העזרה': 'Help topics',

    // ---- שירות
    'תוכנה אחרת במחשב משתמשת בחיבור של השירות.': 'Another program on this computer is using the service’s connection.',
    'השירות החזיר תשובה לא תקינה.': 'The service returned an invalid answer.',
    'השירות החזיר שגיאה (HTTP {status}).': 'The service returned an error (HTTP {status}).',

    // ---- מסכים
    'מתחבר לשירות בר אילן…': 'Connecting to the Bar-Ilan service…',
    'התוסף פועל רק ב-Windows': 'The plugin works only on Windows',
    'פרויקט השו"ת של בר אילן הוא תוכנה ל-Windows, ולכן גם התוסף פועל רק שם.':
      'The Bar-Ilan Responsa Project is Windows software, so the plugin works only there too.',
    'התוסף צריך הרשאה': 'The plugin needs a permission',
    'כדי לדבר עם הרכיב שמחבר את אוצריא לבר אילן, התוסף צריך את ההרשאה "גישה לשירותים מקומיים". היא לא פותחת גישה לאינטרנט.':
      'To talk to the component that connects Otzaria to Bar-Ilan, the plugin needs the "Access to local services" (גישה לשירותים מקומיים) permission. It does not give internet access.',
    'באוצריא פתחו את ההגדרות, ואז "כלים".': 'In Otzaria, open the settings, then "Tools (כלים)".',
    'בשורה של "בר אילן" לחצו על "ניהול הרשאות" (סמל מגן).': 'On the "Bar-Ilan" row, click "Manage permissions" (ניהול הרשאות, a shield icon).',
    'הדליקו את "גישה לשירותים מקומיים".': 'Turn on "Access to local services" (גישה לשירותים מקומיים).',
    'צריך להתקין רכיב קטן, פעם אחת': 'A small component needs to be installed, once',
    'כדי שאוצריא תוכל לעבוד עם תוכנת בר אילן, יש להתקין במחשב את "שירות בר אילן לאוצריא". ההתקנה לוקחת פחות מדקה ואינה דורשת הרשאות מנהל.':
      'For Otzaria to work with Bar-Ilan, install the "Bar-Ilan service for Otzaria" on this computer. It takes less than a minute and needs no administrator rights.',
    'לחצו על "הורדת המתקין".': 'Click "Download installer".',
    'פתחו את הקובץ שירד, לחצו "התקן" ובסוף "סיים".': 'Open the downloaded file, click "Install" and finally "Finish".',
    'חזרו לכאן. המסך יתעדכן מעצמו.': 'Come back here. The screen updates by itself.',
    'הורדת המתקין': 'Download installer',
    'כבר התקנתם? אין צורך להתקין שוב. פותחים מתפריט התחל את "הפעלת שירות בר אילן לאוצריא", והמסך יתעדכן בעוד כמה שניות. השירות אמור לעלות מעצמו בכל כניסה ל-Windows.':
      'Already installed? There is no need to install again. Open "הפעלת שירות בר אילן לאוצריא" (start the Bar-Ilan service for Otzaria) from the Start menu, and the screen updates in a few seconds. The service should start by itself every time you sign in to Windows.',
    'השירות לא מגיב כרגע': 'The service is not responding',
    'אם זה חוזר, הפעלה מחדש של המחשב בדרך כלל פותרת את זה.': 'If this keeps happening, restarting the computer usually fixes it.',
    'צריך לעדכן את התוסף': 'The plugin needs an update',
    'צריך לעדכן את שירות בר אילן': 'The Bar-Ilan service needs an update',
    'גרסת השירות שבמחשב וגרסת התוסף אינן מתאימות זו לזו. המתקין החדש מעדכן את שניהם.':
      'The service on this computer and the plugin do not match. The new installer updates both.',
    'הורדת הגרסה החדשה': 'Download the new version',
    'תוכנה אחרת תופסת את החיבור של השירות': 'Another program is using the service’s connection',
    'תוכנה אחרת במחשב משתמשת בחיבור שהשירות צריך, ולכן השירות לא יכול לפעול. הפעלה מחדש של המחשב בדרך כלל פותרת זאת.':
      'Another program on this computer uses the connection the service needs, so the service cannot run. Restarting the computer usually fixes this.',
    'בר אילן לא נמצא במחשב': 'Bar-Ilan was not found on this computer',
    'התוסף עובד עם תוכנת פרויקט השו"ת של בר אילן, ולא מצא אותה במחשב הזה. אחרי שתותקן, המסך יתעדכן מעצמו.':
      'The plugin works with the Bar-Ilan Responsa Project and did not find it on this computer. Once it is installed, this screen updates by itself.',
    'הכנה חד-פעמית': 'One-time setup',
    'כדי להציג כאן את ספרי בר אילן, התוסף צריך לקרוא פעם אחת את רשימת הספרים מהתוכנה. זה לוקח כמה דקות.':
      'To show the Bar-Ilan books here, the plugin needs to read the book list from the program once. It takes a few minutes.',
    'התחלה': 'Start',
    'נמצא במחשב: פרויקט השו"ת, מהדורה {version}.': 'Found on this computer: the Responsa Project, edition {version}.',
    'קריאת רשימת הספרים לא הושלמה': 'Reading the book list did not finish',
    'שום דבר לא נמחק.': 'Nothing was deleted.',
    'ניסיון נוסף': 'Try again',
    'התקדמות קריאת רשימת הספרים': 'Book list reading progress',
    'מבטל…': 'Cancelling…',
    'ביטול': 'Cancel',
    'קורא מחדש את רשימת הספרים. בינתיים החיפוש עובד על הרשימה הקיימת, ופתיחת ספרים תתאפשר בסיום.':
      'Reading the book list again. Meanwhile search uses the current list, and opening books will be possible when it finishes.',
    // ---- עיון בקטגוריות (0.3.0)
    'עיון בקטגוריות': 'Browsing categories',
    'כשתיבת החיפוש ריקה, הלשונית מציגה את הקטגוריות של בר אילן, ולצד כל אחת מספר הספרים שבה.':
      'When the search box is empty, the tab shows the Bar-Ilan categories, each with its number of books.',
    'לוחצים על קטגוריה כדי להיכנס אליה. השורה שמעל השם מראה איפה אתם בעץ, ולחיצה על כל רמה בה חוזרת אליה.':
      'Click a category to open it. The line above the name shows where you are in the tree; click any level in it to go back there.',
    'חיפוש בתוך קטגוריה מחפש רק בה ובמה שתחתיה. "חיפוש בכל הספרים" יוצא ממנה.':
      'Searching inside a category searches only it and what is under it. "Search all books" leaves it.',
    'הלשונית נפתחת בקטגוריה האחרונה שבה הייתם.': 'The tab reopens in the last category you were in.',
    'חיפוש בתוך "{name}"': 'Search in "{name}"',
    '{found} בתוך "{name}"': '{found} in "{name}"',
    'חיפוש בכל הספרים': 'Search all books',
    'כל הספרים': 'All books',
    'מיקום בעץ של בר אילן': 'Location in the Bar-Ilan tree',
    'הספרייה של בר אילן': 'The Bar-Ilan library',
    'בוחרים קטגוריה, או מחפשים לפי שם הספר, שם המחבר, או שניהם יחד. למשל: אבני נזר, מהרש"א, רא"ש יבמות.':
      'Pick a category, or search by book title, author, or both. For example: אבני נזר, מהרש"א, רא"ש יבמות.',
    'קטגוריות': 'Categories',
    'ספרים בקטגוריה': 'Books in this category',
    'בגרסה הזו של אוצריא עדיין אין אפשרות כזו (היא מתוכננת לגרסה 0.9.98). אפשר לבחור כבר עכשיו, והבחירה תחול כשהיא תגיע.':
      'This version of Otzaria does not have this option yet (it is planned for version 0.9.98). You can choose now, and the choice will apply when it arrives.',
    'חיפוש ספר או מחבר בבר אילן': 'Search for a book or author in Bar-Ilan',
    'אפשר לחפש לפי שם הספר, שם המחבר, או שניהם יחד. למשל: אבני נזר, מהרש"א, רא"ש יבמות.':
      'Search by book title, author, or both. For example: אבני נזר, מהרש"א, רא"ש יבמות.',
    'לא נמצאו ספרים. אפשר לנסות מילה אחרת, או רק חלק מהשם.':
      'No books found. Try another word, or only part of the title.',
    'תוצאות החיפוש': 'Search results',
    'עוד תוצאות': 'More results',
    'טוען…': 'Loading…',
    'פתיחה בבר אילן': 'Open in Bar-Ilan',
    'פותח…': 'Opening…',
    'פרויקט השו"ת (בר אילן)': 'The Responsa Project (Bar-Ilan)',
    'הגדרות': 'Settings',
    'התוסף פועל רק מתוך אוצריא.': 'The plugin works only inside Otzaria.',
    // ---- הודעות שירות, הרשאות ועזרה (0.2.0)
    'אירעה תקלה פנימית בשירות. אפשר לנסות שוב.': 'An internal error occurred in the service. Please try again.',
    'בר אילן פועל כמנהל מערכת, ולכן אין אליו גישה. יש לסגור אותו ולפתוח אותו שוב כרגיל.': 'Bar-Ilan is running as administrator, so it cannot be reached. Close it and open it again normally.',
    'הפעולה בוטלה.': 'The action was cancelled.',
    'השירות שבמחשב אינו מכיר את הפעולה הזו. כנראה שצריך לעדכן אותו.': 'The service on this computer does not know this action. It probably needs an update.',
    'הבקשה גדולה מדי.': 'The request is too large.',
    'השירות דחה את הבקשה.': 'The service rejected the request.',
    'ההוראות המלאות בלשונית "בר אילן".': 'Full instructions are in the "Bar-Ilan" tab.',
    'אין "חיפוש בבר אילן" בתפריט של לחיצה ימנית': '"Search in Bar-Ilan" is missing from the right-click menu',
    'מגבלת החלונות היא הגדרה של בר אילן עצמו. רק כשבר אילן מודיע שאין מקום לחלון נוסף, התוסף סוגר חלון אחד (קודם חלון שהוא פתח) ומנסה שוב. אם ההודעה חוזרת, סוגרים בבר אילן כמה חלונות או מגדילים את המגבלה בהגדרות בר אילן.': 'The window limit is a setting of Bar-Ilan itself. Only when Bar-Ilan says there is no room for another window does the plugin close one window (one it opened, first) and try again. If the message repeats, close a few windows in Bar-Ilan or raise the limit in Bar-Ilan\'s settings.',
    'הוספת רכיבים לתוכנה': 'Add components to the app',
    'לפחות עשרה תווים': 'At least ten characters',
    '"חיפוש בבר אילן" בלחיצה ימנית דורש הרשאה אחת שכבויה עכשיו.': '"Search in Bar-Ilan" from the right-click menu needs one permission that is currently off.',
    'לא להציג שוב': 'Don\'t show again',
    // ---- מסך פתיחה, פרטי ספר, קישורים ויומן
    'יומן פעולות': 'Activity log',
    'אין כרגע חיבור לאינטרנט, ולכן הדף לא ייפתח. הכתובת: {url}': 'There is no internet connection right now, so the page will not open. The address: {url}',
    'מחבר': 'Author',
    'מקום הדפסה': 'Place of printing',
    'שנת הדפסה': 'Year of printing',
    'מהדורה': 'Edition',
    'מיקום בבר אילן': 'Location in Bar-Ilan',
    'נושאים': 'Subjects',
    'קטגוריה מקבילה באוצריא': 'Matching Otzaria category',
    'מזהה בבר אילן': 'Bar-Ilan ID',
    'תוכנת פרויקט השו"ת של בר אילן מותקנת במחשב': 'The Bar-Ilan Responsa Project is installed on this computer',
    '"שירות בר אילן לאוצריא" מותקן ופועל': 'The "Bar-Ilan service for Otzaria" is installed and running',
    'ההרשאה "הוספת רכיבים לתוכנה" דלוקה (לחיפוש בלחיצה ימנית ובמסך הספרייה)': 'The "Add components to the app" (הוספת רכיבים לתוכנה) permission is on (for right-click search and the library screen)',
    'ההרשאה "הוספת רכיבים לתוכנה" דלוקה (לחיפוש בלחיצה ימנית)': 'The "Add components to the app" (הוספת רכיבים לתוכנה) permission is on (for right-click search)',
    'רשימת הספרים נקראה מבר אילן (פעם אחת, כמה דקות)':
      'The book list was read from Bar-Ilan (once, a few minutes)',
    'התקנה והכנה, פעם אחת': 'One-time installation and setup',
    'התוסף עובד גם בלי אינטרנט: הכול קורה במחשב שלכם.': 'The plugin works without internet too: everything happens on your computer.',
    'המדריך המלא באתר': 'The full guide online',
    'פרטים והבהרות בפורום אוצריא': 'Details and clarifications on the Otzaria forum',
    'מוכן': 'Ready',
    'חסר': 'Missing',
    'עוד לא ידוע': 'Not known yet',
    'ברוכים הבאים לבר אילן באוצריא': 'Welcome to Bar-Ilan in Otzaria',
    'התוסף מחבר את אוצריא לתוכנת פרויקט השו"ת של בר אילן שמותקנת במחשב שלכם, ועובד גם בלי אינטרנט.': 'The plugin connects Otzaria to the Bar-Ilan Responsa Project installed on your computer, and works without internet too.',
    'מחפשים ספר או מחבר, ופותחים אותו בבר אילן בלחיצה.': 'Find a book or an author, and open it in Bar-Ilan with one click.',
    'מסמנים מילה או משפט בספר באוצריא, לוחצים לחיצה ימנית ובוחרים "חיפוש בבר אילן".': 'Select a word or a sentence in an Otzaria book, right-click and choose "Search in Bar-Ilan".',
    'ספרי בר אילן מופיעים גם בחיפוש של מסך הספרייה באוצריא.': 'Bar-Ilan books also appear in the Otzaria library screen search.',
    'מה צריך כדי להתחיל': 'What you need to get started',
    'פעולות אחרונות': 'Recent activity',
    'עוד לא נרשמו פעולות.': 'No activity recorded yet.',
    'קישורים': 'Links',
    'אין כרגע חיבור לאינטרנט, ולכן הקישורים לא ייפתחו. כל ההדרכה זמינה בלשונית "עזרה".': 'There is no internet connection right now, so the links will not open. All the guidance is available in the "Help" tab.',
    'המדריך המלא, עם תמונות': 'The full guide, with pictures',
    'התוסף בחנות התוספים של אוצריא': 'The plugin in the Otzaria plugin store',
    'עדכונים ודירוג': 'Updates and ratings',
    'דף התוסף ב-GitHub': 'The plugin page on GitHub',
    'קוד המקור, שינויים בכל גרסה, ומדריך למפתחים': 'Source code, changes in each version, and a developer guide',
    'דיווח או הצעה ב-GitHub': 'Report a problem or suggest an idea on GitHub',
    'למי שיש חשבון GitHub; אפשר גם בטופס שלמעלה': 'For those with a GitHub account; you can also use the form above',
    'המתקין של השירות ושל התוסף יחד': 'The installer for both the service and the plugin',
    'הורדת השירות בלבד': 'Download the service only',
    'בלי קובץ התוסף: למי שהתוסף כבר אצלו, למשל מחנות אוצריא': 'Without the plugin file: for those who already have the plugin, for example from the Otzaria store',
    'מסך הפתיחה': 'Welcome screen',
    'הדיווח נשלח למפתח דרך אוצריא, יחד עם פרטי המערכת, יומן הפעולות האחרונות (כולל חיפושים וספרים שנפתחו) ויומן השירות (מהדורות בר אילן שנמצאו ומיקומן). שם המשתמש מושמט מכל נתיב. לפני השליחה אוצריא מבקשת אישור.':
      'The report is sent to the developer through Otzaria, with the system details, the recent activity log (including searches and opened books) and the service log (the Bar-Ilan editions found and their locations). The user name is removed from every path. Otzaria asks for confirmation before sending.',
    'קוד לתמיכה: {code}': 'Support code: {code}',
    'אם דף ההורדה נפתח עם שגיאה, ייתכן שסינון אינטרנט חוסם אותה. אפשר להוריד את המתקין במחשב אחר ולהעביר אותו בדיסק און קי. כתובת ההורדה: {url}':
      'If the download page opens with an error, an internet filter may be blocking it. You can download the installer on another computer and bring it over on a USB drive. The download address is: {url}',
    'גם באוצריא ניידת (על דיסק און קי) מתקינים את השירות במחשב עצמו, פעם אחת בכל מחשב שעובדים בו.':
      'With a portable Otzaria (on a USB drive) too, the service is installed on the computer itself, once on each computer you work on.',
    'אין כרגע חיבור לאינטרנט. אפשר להוריד את המתקין במחשב אחר ולהעביר אותו בדיסק און קי. כתובת ההורדה: {url}':
      'There is no internet connection right now. You can download the installer on another computer and bring it over on a USB drive. The download address is: {url}',
    'פרטי הספר': 'Book details',
    // ---- הבהרה: רישיון
    'הבהרה חשובה': 'Important notice',
    'התוסף נועד לסייע למי שרכש כדין רישיון לתוכנת פרויקט השו"ת של אוניברסיטת בר אילן. הוא עובד רק עם התוכנה שמותקנת אצלכם, ואינו מעתיק, שומר או שולח את תוכן הספרים, חוץ מביוגרפיה שביקשתם (נשמרת רק במחשב שלכם) ומההערות האישיות שכתבתם בעצמכם (מועברות לאוצריא לפי בקשתכם). חוץ מזה הוא רק מבקש מבר אילן לפתוח ספר או לחפש, כפי שהייתם עושים בעצמכם.': 'This plugin is meant to help those who have lawfully purchased a license for the Bar-Ilan University Responsa Project. It works only with the program installed on your computer, and does not copy, store or send the content of the books, except for a biography you asked for (saved only on your computer) and the personal notes you wrote yourself (transferred to Otzaria at your request). Otherwise it only asks Bar-Ilan to open a book or to search, as you would yourself.',
    'אין להשתמש בו עם עותק שאינו מורשה. "שארית ישראל לא יעשו עוולה" (צפניה ג, יג).': 'Do not use it with an unlicensed copy. "The remnant of Israel shall not do iniquity" (Zephaniah 3:13).',
    'הבנתי, בואו נתחיל': 'I understand, let\'s start',
    // ---- ניסוחים מסבב ה-QA
    'בר אילן לא מצא תוצאות עבור "{query}" במאגרים שנבחרו, ושואל אם לחפש בכל המאגרים. עונים על השאלה בחלון של בר אילן.': 'Bar-Ilan found no results for "{query}" in the selected databases and asks whether to search all of them. Answer the question in the Bar-Ilan window.',
    'פתיחת ההגדרות': 'Open settings',
    'לא הצלחתי לפתוח את ההגדרות. אפשר לפתוח אותן בסמל ההגדרות בסרגל הצד של אוצריא.': 'Could not open the settings. You can open them with the settings icon in the side bar of Otzaria.',
    'אפשר לפתוח את לשונית התוסף מאוצריא: כלים ← תוספים ← "בר אילן".': 'You can open the plugin tab in Otzaria: Tools (כלים) → Plugins (תוספים) → "בר אילן".',
    'כדי שגם הקיצור {shortcut} יעבוד: הגדרות אוצריא ← כלים ← בר אילן ← "ניהול הרשאות" ← הדליקו "קיצורי מקלדת".': 'For the {shortcut} shortcut to work too: Otzaria settings → Tools (כלים) → Bar-Ilan (בר אילן) → Manage permissions (ניהול הרשאות) → turn on "Keyboard shortcuts" (קיצורי מקלדת).',
    'קריאת הרשימה מחדש': 'Read the list again',
    'חיפוש טקסט מתוך ספר פתוח': 'Searching text from an open book',
    'בזמן הקריאה בר אילן עובד לבד: אל תלחצו בו ואל תסגרו אותו. אפשר להמשיך לעבוד באוצריא.': 'While it reads, Bar-Ilan works on its own: do not click in it or close it. You can keep working in Otzaria.',
    'התוסף אינו מוצר רשמי של אוניברסיטת בר אילן ואינו קשור אליה. כל הזכויות על התוכנה ועל התוכן שבה שמורות לבעליהן.': 'The plugin is not an official product of Bar-Ilan University and is not affiliated with it. All rights to the software and its content belong to their owners.',
    'מה שחסר מוסבר בלשונית עצמה, צעד אחר צעד. אפשר לחזור למסך הזה מהלשונית "אודות ודיווח" ← "מסך הפתיחה".': 'Whatever is missing is explained step by step in the tab itself. You can return to this screen from the "About and report" tab → "Welcome screen".',
    'Windows לפעמים משאיר את חלון בר אילן מאחור, והוא מהבהב בשורת המשימות. לוחצים עליו בשורת המשימות.': 'Windows sometimes keeps the Bar-Ilan window behind, and it flashes in the taskbar. Click it in the taskbar.',
    'לא מוצאים את ההרשאה "הוספת רכיבים לתוכנה"': 'Cannot find the "Add components to the app" permission',
    'בהגדרות אוצריא ← כלים, בשורה של "בר אילן", לוחצים על "ניהול הרשאות" (סמל מגן) ומדליקים אותה. בהודעה שמעל שורת החיפוש יש כפתור "פתיחת ההגדרות".': 'In Otzaria settings → Tools (כלים), on the "Bar-Ilan" row, click "Manage permissions" (ניהול הרשאות, a shield icon) and turn it on. The notice above the search bar has an "Open settings" button.',
    'קריאת הביוגרפיות מראש נעצרה': 'Reading all biographies in advance stopped',
    'מאמר בודד שנכשל אינו עוצר אותה, ושורות הפרדה בעץ ("---- שאר הראשונים ----") מדולגות. היא נעצרת רק אחרי חמישה כשלים ברצף: אז בודקים שבר אילן לא תקועה (חלון פתוח בה שממתין לתשובה) ולוחצים שוב "התחלה".': 'A single article that fails does not stop it, and separator rows in the tree ("---- שאר הראשונים ----") are skipped. It stops only after five failures in a row: then check that Bar-Ilan is not stuck (a window open in it waiting for an answer) and click "Start" again.',
    'כתוב שבבר אילן פתוחים חלונות רבים מדי': 'It says too many windows are open in Bar-Ilan',
    '"העתקת הפרטים" מעתיקה גם את יומן הפעולות ואת יומן השירות, כדי לצרף אותם לפנייה.':
      '"Copy details" also copies the activity log and the service log, so you can attach them to a support request.',
    'השירות הפסיק לענות בזמן קריאת הרשימה. אפשר לנסות שוב.': 'The service stopped answering while reading the list. Please try again.',
    'בזמן הזה בר אילן ייפתח ויעבוד לבד. אל תלחצו בו ואל תסגרו אותו עד הסיום; אפשר להמשיך לעבוד באוצריא.': 'Meanwhile Bar-Ilan opens and works on its own. Do not click in it or close it until it finishes; you can keep working in Otzaria.',
    'בר אילן פתוח ועובד כרגע לבד. אל תלחצו בו ואל תסגרו אותו. אפשר להמשיך לעבוד באוצריא, וגם לסגור את הלשונית הזו: הקריאה תמשיך.': 'Bar-Ilan is open and working on its own. Do not click in it or close it. You can keep working in Otzaria, and even close this tab: the reading continues.',
    // ---- חיפוש מתקדם
    'מילה חלופית': 'Alternative word',
    'מילה {n}, חלופה {k}': 'Word {n}, alternative {k}',
    'מילה {n}': 'Word {n}',
    'או': 'or',
    'הסרת "{word}"': 'Remove "{word}"',
    'הסרת מילה {n}': 'Remove word {n}',
    'או מילה אחרת': 'Or another word',
    'איך לחפש את המילה': 'How to search for the word',
    'בדיוק כפי שנכתבה': 'Exactly as written',
    'אפשר לסמן כמה, ומספיקה אחת מהן.': 'You can tick several; any one of them is enough.',
    'אותיות שימוש לפניה': 'Prefix letters before it',
    'סיומות': 'Suffixes',
    'כל צורות הערך המילוני': 'All forms of the dictionary entry',
    'כל המילים מאותו שורש': 'All words from the same root',
    'התרגום לארמית': 'The Aramaic translation',
    'כל צורות הערך': 'All forms of the entry',
    'כל המילים מהשורש': 'All words from the root',
    'בכל אחת מהצורות האלה: {forms}': 'in any of these ways: {forms}',
    'בלי המילה הזו': 'Without this word',
    'מקורות שבהם היא מופיעה לא יוצגו': 'Sources that contain it are left out',
    'מיד אחריה': 'Right after it',
    'עד כמה מילים אחריה': 'Up to a few words after it',
    'עד כמה מילים לפניה או אחריה': 'Up to a few words before or after it',
    'המילה הבאה:': 'The next word:',
    'המרחק עד המילה הבאה': 'Distance to the next word',
    'עד': 'Up to',
    'מילים': 'words',
    'הוספת מילה': 'Add a word',
    'למשל: נר [1:4] שבת': 'For example: נר [1:4] שבת',
    'השאילתה בתחביר של בר אילן': 'The query in Bar-Ilan syntax',
    'הסימנים מוסברים למטה, ב"סימני החיפוש של בר אילן".': 'The signs are explained below, under "Bar-Ilan search signs".',
    'מה לחפש': 'What to search for',
    'כתיבה בתחביר של בר אילן': 'Write in Bar-Ilan syntax',
    'עוד לא נבחר דבר. בוחרים ברשימה שלמטה.': 'Nothing is selected yet. Choose from the list below.',
    'נבחרו לחיפוש': 'Selected for the search',
    'הסרת "{name}" מהחיפוש': 'Remove "{name}" from the search',
    'פתיחת "{name}"': 'Open "{name}"',
    'מיקום ברשימה': 'Location in the list',
    'כמו "חיפוש בכל המאגרים" בבר אילן.': 'Like "Search all databases" (חיפוש בכל המאגרים) in Bar-Ilan.',
    'הספרים שכבר נבחרו בבר אילן, ב"המאגרים המשתתפים".': 'The books already selected in Bar-Ilan, under "Participating databases" (המאגרים המשתתפים).',
    'הבחירה נשמרת גם בבר אילן, ותקפה גם לחיפושים הבאים בו.': 'The selection is also saved in Bar-Ilan, and applies to later searches there too.',
    'איפה לחפש': 'Where to search',
    'קטגוריות וספרים שאבחר': 'Categories and books I choose',
    'הבחירה שבבר אילן': 'The selection in Bar-Ilan',
    'אפשרויות': 'Options',
    'כולל ראשי תיבות': 'Include abbreviations',
    'למשל "צער בעלי חיים" ימצא גם "צעב"ח"': 'For example, "צער בעלי חיים" also finds "צעב"ח"',
    'לבחור צורות לפני התוצאות': 'Choose forms before the results',
    'בר אילן יפתח את "ניהול הצורות", ושם בוחרים אילו צורות של המילים ייכללו': 'Bar-Ilan opens "Forms management" (ניהול הצורות), where you choose which forms of the words to include',
    'השאילתה תופיע כאן': 'The query appears here',
    'העתקת השאילתה': 'Copy the query',
    'סימני החיפוש של בר אילן ודוגמאות': 'Bar-Ilan search signs and examples',
    'ניקוי': 'Clear',
    'פתיחת בר אילן': 'Open Bar-Ilan',
    'מחפש…': 'Searching…',
    'שירות בר אילן שבמחשב ישן ואינו מכיר את החיפוש המתקדם. כדאי להוריד את הגרסה החדשה.': 'The Bar-Ilan service on this computer is old and does not support advanced search. Download the new version.',
    'תוספות דקדוקיות': 'Grammatical additions',
    'כל אות': 'Any letters',
    'מילה שמתחילה כך': 'A word that starts like this',
    'מילה שמסתיימת כך': 'A word that ends like this',
    'מילה שמכילה את האותיות': 'A word that contains these letters',
    'כתיב': 'Spelling',
    'צורות': 'Forms',
    'כולל התרגום לארמית': 'Including the Aramaic translation',
    'רשימות שלי בבר אילן': 'My lists in Bar-Ilan',
    'משפחת מילים שהגדרתי': 'A word family I defined',
    'חיפוש שמור': 'Saved search',
    'כתבו את השאילתה, עם לפחות מילה אחת בעברית.': 'Write the query, with at least one Hebrew word.',
    'השאילתה ארוכה מדי. אפשר עד {max} תווים.': 'The query is too long. Up to {max} characters are allowed.',
    'התו "{char}" אינו חלק מהתחביר של בר אילן.': 'The character "{char}" is not part of the Bar-Ilan syntax.',
    'כתבו לפחות מילה אחת לחיפוש.': 'Write at least one word to search for.',
    'צריך לפחות מילה אחת שאינה מסומנת "בלי המילה הזו".': 'At least one word must not be marked "Without this word".',
    '"{word}" אינה מילה בעברית. מותר להוסיף בה רק את סימני החיפוש ? ~ * @.': '"{word}" is not a Hebrew word. Only the search signs ? ~ * @ may be added to it.',
    'משפחה וחיפוש שמור הם שם אחד, בלי מילים חלופיות.': 'A family or saved search is one name, without alternative words.',
    'בחרו לפחות קטגוריה או ספר אחד, או חפשו בכל הספרים.': 'Choose at least one category or book, or search all books.',
    'נר ושבת, עד ארבע מילים זו מזו': 'נר and שבת, up to four words apart',
    'חכמים תקנו, או תקנו חכמים': 'חכמים תקנו, or תקנו חכמים',
    'עגונה, גוי ועדות, בכל סדר ובטווח של עשר מילים': 'עגונה, גוי and עדות, in any order within ten words',
    'השחתת עצים: קוצץ, עוקר או משחית, ליד עץ, אילן או נטיעה': 'Destroying trees: קוצץ, עוקר or משחית, near עץ, אילן or נטיעה',
    'נר ליד חנוכה: עם אותיות שימוש, וגם בארמית': 'נר near חנוכה: with prefix letters, and also in Aramaic',
    'אהרון הכהן, בכתיב מלא או חסר ועם אותיות שימוש': 'אהרון הכהן, in full or defective spelling and with prefix letters',
    'טלפון בכל צורות הכתיב (טליפון, טעלעפאן)': 'טלפון in every spelling (טליפון, טעלעפאן)',
    'ישראל, בלי "בני ישראל"': 'ישראל, without "בני ישראל"',
    'המילים צמודות, בסדר הזה': 'The words together, in this order',
    '"שבת" עד ארבע מילים אחרי "נר"': '"שבת" up to four words after "נר"',
    'לפניה או אחריה': 'Before or after it',
    'כל המילים, בכל סדר, עד עשר מילים זו מזו': 'All the words, in any order, up to ten words apart',
    'אחת מהמילים': 'One of the words',
    'אותיות שימוש לפני המילה, סיומות דקדוקיות אחריה': 'Prefix letters before the word, grammatical suffixes after it',
    'כל אותיות לפני המילה או אחריה': 'Any letters before or after the word',
    'כתיב מלא או חסר': 'Full or defective spelling',
    'עם או בלי גרשיים': 'With or without quotation marks',
    'כל צורות הערך, כל המילים מהשורש': 'All forms of the entry, all words from the root',
    'בלי מקורות שבהם המילה מופיעה': 'Without sources that contain the word',
    'משפחת מילים, חיפוש שמור': 'Word family, saved search',
    'בתוך מילה: אות אחת, עד אות אחת, כל מספר אותיות, בלי אות': 'Inside a word: one letter, up to one letter, any number of letters, no letter',
    'אפשר לבחור עד {max} קטגוריות וספרים. כדאי לבחור קטגוריה שמעליהם.': 'Up to {max} categories and books can be chosen. Choose a category above them instead.',
    'בר אילן פתוח. אם הוא לא הופיע מעל אוצריא, עוברים אליו בשורת המשימות.': 'Bar-Ilan is open. If it did not appear above Otzaria, switch to it from the taskbar.',
    'השאילתה הועתקה.': 'The query was copied.',
    'ההעתקה לא הצליחה. אפשר לסמן את השאילתה ולהעתיק ידנית.': 'Copying failed. You can select the query and copy it manually.',
    'בר אילן לא קיבל את השאילתה. יש לבדוק את הסימנים שבה.': 'Bar-Ilan did not accept the query. Check its signs.',
    'חלק מהקטגוריות או הספרים שנבחרו לא נמצאו בבר אילן. אפשר לקרוא את רשימת הספרים מחדש ולנסות שוב.': 'Some of the chosen categories or books were not found in Bar-Ilan. You can read the book list again and retry.',
    'בר אילן פתח את "ניהול הצורות". בוחרים בו את הצורות שרוצים ולוחצים "אישור", ואז יוצגו התוצאות.': 'Bar-Ilan opened "Forms management" (ניהול הצורות). Choose the forms you want there and click "OK" (אישור); the results then appear.',
    'בר אילן מצא {count} תוצאות. הן פתוחות בחלון של בר אילן.': 'Bar-Ilan found {count} results. They are open in the Bar-Ilan window.',
    'התוצאות פתוחות בחלון של בר אילן.': 'The results are open in the Bar-Ilan window.',
    'בר אילן לא מצא תוצאות בספרים שנבחרו, ושואל אם לחפש בכל המאגרים. עונים על השאלה בחלון של בר אילן.': 'Bar-Ilan found no results in the chosen books and asks whether to search all databases. Answer the question in the Bar-Ilan window.',
    // ---- 0.5.0: לשוניות, חיפוש בטקסט, איתור מקום
    'בלי המילה': 'Without the word',
    'חזרה לבונה החיפוש': 'Back to the search builder',
    'מילים לחיפוש, למשל: נר שבת': 'Words to search, e.g. נר שבת',
    'מילים לחיפוש בבר אילן': 'Words to search in Bar-Ilan',
    'המילים יחופשו צמודות, בסדר שנכתבו. לחיפוש מילים רחוקות, צורות אחרות של מילה או מילים חלופיות — "חיפוש מתקדם".': 'The words are searched next to each other, in the order written. To search for words further apart, other forms of a word or alternative words, use "Advanced search".',
    'בספרים שכבר נבחרו בבר אילן.': 'In the books already selected in Bar-Ilan.',
    'רק ב: {names}, ועוד {count}.': 'Only in: {names}, and {count} more.',
    'רק ב: {names}.': 'Only in: {names}.',
    'בכל הספרים.': 'In all books.',
    'מה יחופש': 'What will be searched',
    'כותבים מילים, וכאן יוסבר מה יחופש.': 'Write some words, and this will explain what will be searched.',
    'בתחביר של בר אילן:': 'In Bar-Ilan syntax:',
    'סוג החיפוש': 'Search type',
    'חיפוש רגיל': 'Regular search',
    'חיפוש מתקדם': 'Advanced search',
    // ---- ניסוח חופשי
    'ניסוח חופשי': 'Free wording',
    'למשל: האם מותר לנסוע באופניים בשבת': 'e.g. האם מותר לנסוע באופניים בשבת',
    'שאלה או משפט לחיפוש בבר אילן': 'A question or sentence to search in Bar-Ilan',
    'כותבים שאלה או משפט, וכאן יוסבר מה יחופש.': 'Write a question or sentence, and this will explain what will be searched.',
    'בר אילן יחפש מקורות לפי הניסוח: "{text}"': 'Bar-Ilan will look for sources by the wording: "{text}"',
    'כתבו שאלה או משפט בעברית.': 'Write a question or sentence in Hebrew.',
    'בר אילן מצא מקורות לפי הניסוח. הם פתוחים בחלון של בר אילן.':
      'Bar-Ilan found sources by the wording. They are open in the Bar-Ilan window.',
    'שירות בר אילן שבמחשב ישן ואינו מכיר את החיפוש הזה. כדאי להוריד את הגרסה החדשה.':
      'The Bar-Ilan service on this computer is old and does not support this search. Download the new version.',
    'חיפוש בטקסט': 'Text search',
    'החיפוש רץ בבר אילן, והתוצאות נפתחות בחלון שלו.': 'The search runs in Bar-Ilan, and the results open in its window.',
    'כתבו מילה אחת או יותר בעברית לחיפוש.': 'Write one or more Hebrew words to search.',
    'הטקסט ארוך מדי. אפשר עד {max} תווים.': 'The text is too long. Up to {max} characters.',
    'עם אותיות שימוש': 'with prefix letters',
    'עם סיומות': 'with suffixes',
    'או מילה שמתחילה כך': 'or a word that starts like this',
    'או מילה שמסתיימת כך': 'or a word that ends like this',
    'או מילה שמכילה את האותיות': 'or a word that contains these letters',
    'בכתיב מלא או חסר': 'in full or defective spelling',
    'בכל צורות הערך': 'in all forms of the entry',
    'וכל המילים מהשורש': 'and all words from the root',
    '(משפחת מילים)': '(word family)',
    '(חיפוש שמור)': '(saved search)',
    'ומיד אחריה': 'and right after it',
    'ולפניה או אחריה (עד {count} מילים ממנה)': 'and before or after it (up to {count} words away)',
    'ואחריה (עד {count} מילים ממנה)': 'and after it (up to {count} words away)',
    'מקורות שבהם מופיעה המילה "{word}".': 'Sources in which the word "{word}" appears.',
    'מקורות שבהם המילים "{words}" מופיעות צמודות, בסדר הזה.': 'Sources in which the words "{words}" appear next to each other, in this order.',
    'מקורות שבהם מופיעות כל המילים, בכל סדר, עד {count} מילים זו מזו:': 'Sources in which all the words appear, in any order, up to {count} words apart:',
    'מקורות שבהם מופיעה המילה {term}': 'Sources in which the word {term} appears',
    'בלי מקורות שבהם מופיעה המילה {term}.': 'Without sources in which the word {term} appears.',
    'כולל ראשי תיבות: "צער בעלי חיים" ימצא גם "צעב"ח".': 'Including abbreviations: "צער בעלי חיים" also finds "צעב"ח".',
    'לפני התוצאות בר אילן יציג את הצורות שנמצאו, לבחירה.': 'Before the results, Bar-Ilan will show the forms it found, to choose from.',
    'נמצאו {count} מקורות. בוחרים את המקור לפתיחה.': '{count} sources found. Choose the source to open.',
    'לא ניתן לקרוא את רשימת הספרים. אפשר לבנות אותה מחדש בלשונית "הגדרות".': 'The book list cannot be read. You can rebuild it in the "Settings" tab.',
    'שם ספר ומקום, למשל: בראשית ב ג': 'Book and location, e.g. בראשית ב ג',
    'שם ספר ומקום בו': 'Book name and location in it',
    'נמצאו {count} מקורות עבור "{ref}". בוחרים את המקור לפתיחה:': '{count} sources found for "{ref}". Choose the source to open:',
    'אחרונים:': 'Recent:',
    'דוגמאות:': 'Examples:',
    'איך כותבים מקום': 'How to write a location',
    'שם הספר כמו בבר אילן, בכתיב מלא, ואחריו המקום: "בראשית ב ג", "ברכות דף ב עמוד א".': 'The book name as in Bar-Ilan, in full spelling, followed by the location: "בראשית ב ג", "ברכות דף ב עמוד א".',
    'אפשר לכתוב גם את שם היחידה: "פרק", "דף", "סימן", "סעיף", "הלכה".': 'You can also write the unit name: "פרק", "דף", "סימן", "סעיף", "הלכה".',
    'כשבר אילן מוצא כמה מקורות, למשל החומש ומפרשיו, בוחרים מהרשימה.': 'When Bar-Ilan finds several sources, such as the Chumash and its commentaries, choose from the list.',
    'מהרשימה בלשונית "ספרים": "פתיחה במקום מסוים" ממלא כאן את שם הספר.': 'From the list in the "Books" tab: "Open at a location" fills in the book name here.',
    'שירות בר אילן שבמחשב ישן ואינו מכיר את איתור המקום. כדאי להוריד את הגרסה החדשה.': 'The Bar-Ilan service on this computer is old and does not support finding a location. Download the new version.',
    'איתור מקום': 'Find a location',
    'כותבים שם ספר ומקום בו, ובר אילן נפתח ישר במקום הזה.': 'Write a book name and a location in it, and Bar-Ilan opens right at that location.',
    'כתבו שם ספר ומקום בו, למשל "בראשית ב ג".': 'Write a book name and a location in it, e.g. "בראשית ב ג".',
    'חסר המקום בספר. כותבים אחרי שם הספר את הפרק, הדף או הסימן, למשל "{example}".': 'The location in the book is missing. After the book name, write the chapter, page or section, e.g. "{example}".',
    'מתקינים את "שירות בר אילן לאוצריא": בלשונית "ספרים" יש כפתור "הורדת המתקין". המתקין מוסיף לאוצריא גם את התוסף, ואינו דורש הרשאות מנהל.': 'Install the "Bar-Ilan service for Otzaria": the "Books" tab has a "Download the installer" button. The installer also adds the plugin to Otzaria, and does not need administrator rights.',
    'בהגדרות אוצריא ← כלים ← בר אילן ← "ניהול הרשאות" מדליקים את "הוספת רכיבים לתוכנה", בשביל החיפוש בלחיצה ימנית וספרי בר אילן במסך הספרייה.': 'In Otzaria settings → Tools → Bar-Ilan → Manage permissions, turn on "Add components to the app", for right-click search and Bar-Ilan books on the library screen.',
    'בלשונית "ספרים" לוחצים "התחלה", והתוסף קורא את רשימת הספרים (כמה דקות).':
      'In the "Books" tab, click "Start", and the plugin reads the book list (a few minutes).',
    'ספרים: חיפוש ספר ופתיחתו': 'Books: finding a book and opening it',
    'בלשונית "ספרים" מקלידים שם ספר, שם מחבר, או שניהם יחד.': 'In the "Books" tab, type a book name, an author name, or both.',
    'לוחצים על "פתיחה בבר אילן" ליד הספר. בר אילן נפתח (או עולה לחזית) עם הספר, תוך שניות ספורות.': 'Click "Open in Bar-Ilan" next to the book. Bar-Ilan opens (or comes to the front) with the book within a few seconds.',
    '"פרטי הספר" מציג את המחבר, מקום ושנת ההדפסה, המהדורה ומיקום הספר בבר אילן.': '"Book details" shows the author, place and year of printing, the edition and where the book is in Bar-Ilan.',
    '"פתיחה במקום מסוים" עובר ל"איתור מקום" עם שם הספר, ונשאר רק לכתוב את המקום.': '"Open at a location" switches to "Find a location" with the book name, so you only need to write the location.',
    'בלשונית "איתור מקום" כותבים שם ספר ומקום בו, למשל "בראשית ב ג" או "ברכות דף ב עמוד א".': 'In the "Find a location" tab, write a book name and a location in it, e.g. "בראשית ב ג" or "ברכות דף ב עמוד א".',
    'לוחצים "פתיחה בבר אילן", והספר נפתח ישר במקום הזה.': 'Click "Open in Bar-Ilan", and the book opens right at that location.',
    'כשבר אילן מוצא כמה מקורות, למשל החומש ומפרשיו, בוחרים את המקור מהרשימה.': 'When Bar-Ilan finds several sources, such as the Chumash and its commentaries, choose the source from the list.',
    'המקומות האחרונים נשמרים, ולחיצה עליהם פותחת אותם שוב.': 'Recent locations are saved, and clicking one opens it again.',
    'אפשר לכבות זאת בלשונית "הגדרות".': 'You can turn this off in the "Settings" tab.',
    'אחרי התקנת מהדורה חדשה של בר אילן: לשונית "הגדרות" ← "קריאה מחדש".': 'After installing a new edition of Bar-Ilan: "Settings" tab → "Read again".',
    'בלשונית "הגדרות" מדליקים או מכבים את החיפוש בלחיצה ימנית ואת ספרי בר אילן במסך הספרייה, בוחרים גופן, גודל תצוגה ושפה (עברית או English), קוראים מחדש את רשימת הספרים ויוצרים קיצור דרך.': 'In the "Settings" tab you turn right-click search and Bar-Ilan books on the library screen on or off, choose a language (Hebrew or English), read the book list again and create a shortcut.',
    'ייתכן שחלון בבר אילן ממתין לתשובה — עוברים לבר אילן וסוגרים אותו. אם זה חוזר בספר מסוים, קוראים את רשימת הספרים מחדש: לשונית "הגדרות" ← "קריאה מחדש".': 'A window in Bar-Ilan may be waiting for an answer — switch to Bar-Ilan and close it. If it keeps happening with a specific book, read the book list again: "Settings" tab → "Read again".',
    'צריך לסמן טקסט לפני הלחיצה הימנית, והמתג בלשונית "הגדרות" צריך להיות דלוק. הפריט מופיע אחרי שלשונית "בר אילן" נפתחה פעם אחת והתחברה לשירות. אם המתג לא זמין: הגדרות אוצריא ← כלים ← בר אילן ← "ניהול הרשאות" ← הדליקו את ההרשאות "הוספת רכיבים לתוכנה" ו"פריטים בתפריט הטקסט".': 'Select text before right-clicking, and the switch in the "Settings" tab must be on. The item appears after the "Bar-Ilan" tab has been opened once and connected to the service. If the switch is unavailable: Otzaria settings → Tools → Bar-Ilan → Manage permissions → turn on the permissions "Add components to the app" and "Text menu items".',
    'בלחיצה ימנית כתוב ש"שירות בר אילן אינו פועל"': 'Right-click says "The Bar-Ilan service is not running"',
    'השירות לא ענה במחשב. פותחים את לשונית "בר אילן": היא בודקת מה חסר ומציעה מה לעשות. אחרי התקנה חדשה של השירות, פתיחה אחת של הלשונית מחברת אותו שוב.': 'The service did not answer on this computer. Open the "Bar-Ilan" tab: it checks what is missing and suggests what to do. After a new installation of the service, opening the tab once connects it again.',
    'האם התוסף רץ ברקע?': 'Does the plugin run in the background?',
    'לא. החיפוש בלחיצה ימנית והפתיחה ממסך הספרייה עוברים ישר מאוצריא לשירות, בלי להעיר את התוסף. מה שפועל תמיד הוא "שירות בר אילן לאוצריא": תהליך קטן (כ-16MB) שממתין לבקשות ואינו צורך מעבד בינתיים.': 'No. Right-click search and opening from the library screen go straight from Otzaria to the service, without waking the plugin. What always runs is the "Bar-Ilan service for Otzaria": a small process (about 16MB) that waits for requests and uses no processor time meanwhile.',
    'המתג בלשונית "הגדרות" צריך להיות דלוק, ורשימת הספרים צריכה להיקרא לפחות פעם אחת. מקלידים לפחות שלוש אותיות.': 'The switch in the "Settings" tab must be on, and the book list must have been read at least once. Type at least three letters.',
    '"איתור מקום" לא מוצא את המקום': '"Find a location" does not find the location',
    'כותבים את שם הספר כמו בבר אילן, בכתיב מלא, ואחריו את המקום: "בראשית ב ג", "ברכות דף ב עמוד א", "שולחן ערוך אורח חיים סימן א". אפשר לבדוק את שם הספר בלשונית "ספרים".': 'Write the book name as in Bar-Ilan, in full spelling, followed by the location: "בראשית ב ג", "ברכות דף ב עמוד א", "שולחן ערוך אורח חיים סימן א". You can check the book name in the "Books" tab.',
    'פורט השירות': 'Service port',
    'פתיחה במקום מסוים': 'Open at a location',
    'פתיחה במקום מסוים: {title}': 'Open at a location: {title}',
    'לא המילה {term}': 'not the word {term}',
    'בר אילן ענה הפעם ברשימה אחרת. בוחרים שוב את המקור.': 'Bar-Ilan answered with a different list this time. Choose the source again.',
    'לשוניות התוסף': 'Plugin tabs',
    'ספרים': 'Books',
    'עזרה': 'Help',
    'אודות': 'About',
    'מחפשים בטקסט של כל הספרים, או פותחים מקום מדויק — למשל "בראשית ב ג".': 'Search the text of all books, or open an exact location — e.g. "בראשית ב ג".',
    'שירות בר אילן שבמחשב ישן, ולכן "חיפוש בבר אילן" בלחיצה ימנית ופתיחת ספרים מחיפוש הספרייה אינם זמינים. כדאי להוריד את הגרסה החדשה.':
      'The Bar-Ilan service on this computer is outdated, so "Search in Bar-Ilan" from the right-click menu and opening books from the library search are unavailable. Please download the new version.',

    // ---- 0.5.2: שירות ישן מהתוסף, המתנה לבר אילן בקריאת הרשימה
    'שירות בר אילן שבמחשב (גרסה {service}) ישן מהתוסף (גרסה {plugin}). כדאי לעדכן אותו: מדף התוסף בחנות של אוצריא, או בהתקנה המלאה מגיטהב.':
      'The Bar-Ilan service on this computer (version {service}) is older than the plugin (version {plugin}). Update it from the plugin page in the Otzaria store, or with the full installer from GitHub.',
    'לדף בחנות': 'Store page',
    'הורדה מגיטהב': 'Download from GitHub',
    'שירות בר אילן שבמחשב ישן (גרסה {service}), והתיקון לתקלה הזו נמצא כנראה בגרסה החדשה ({plugin}). התקינו אותה מדף התוסף בחנות של אוצריא, או מגיטהב.':
      'The Bar-Ilan service on this computer is old (version {service}), and the fix for this problem is probably in the new version ({plugin}). Install it from the plugin page in the Otzaria store, or from GitHub.',
    'בר אילן לא מגיב כרגע. הקריאה ממתינה לו וממשיכה מעצמה; אין צורך לבטל.':
      'Bar-Ilan is not responding right now. The read is waiting for it and will continue on its own; there is no need to cancel.',
    'בר אילן נתקל בתקלה, והשירות טיפל בה. הקריאה ממשיכה.': 'Bar-Ilan ran into a problem, and the service handled it. The read continues.',

    // ---- 0.5.2: אפשרויות המילה מדיאלוג החיפוש של אוצריא
    'לא עבר במדויק: {names}.': 'Not carried over exactly: {names}.',

    // ---- 0.5.4: חלון ניהול הצורות בחיפוש מטקסט מסומן
    'חלון ניהול הצורות בחיפוש מטקסט מסומן': 'Word forms window when searching selected text',
    'ב"חיפוש בבר אילן" מהלחיצה הימנית, בר אילן מציג קודם את צורות המילים לבחירה, ורק אחר כך את התוצאות. כשהמתג כבוי, התוצאות מוצגות מיד. ההגדרה בבר אילן עצמו לא משתנה.':
      'With "Search in Bar-Ilan" from the right-click menu, Bar-Ilan first shows the word forms to choose from, and only then the results. When this is off, the results appear right away. The setting in Bar-Ilan itself does not change.',
    'שירות בר אילן שבמחשב ישן ואינו מכיר את ההגדרה הזו, ולכן החלון נפתח לפי ההגדרה בבר אילן. כדאי להוריד את הגרסה החדשה.':
      'The Bar-Ilan service on this computer is old and does not know this setting, so the window follows the setting in Bar-Ilan. Downloading the new version is recommended.',

    // ---- 0.5.6: חיפוש רגיל ב"חיפוש קל" של בר אילן
    'בר אילן יחפש את "{words}" ב"חיפוש קל", לפי ההגדרות שבחרתם שם (למשל אותיות שימוש ומרחק בין המילים).':
      'Bar-Ilan will search for "{words}" with its Easy Search (חיפוש קל), using the settings you chose there (for example prefixes and the distance between words).',
    'בר אילן לא זיהה את "{ref}" כמקום, ולכן נפתח המקום שבו קוראים.':
      'Bar-Ilan did not recognize "{ref}" as a location, so the place you are reading was opened instead.',

    // ---- חיפוש בטקסט 0.6.0: סוגי חיפוש, חיפוש קל, טווחים, ביטויים ודוגמאות
    'מילה או ביטוי חלופי': 'Alternative word or phrase',
    'מילה או ביטוי': 'Word or phrase',
    'בסדר שכתבתי': 'In the order I wrote',
    'ובין מילה למילה — המרחק שבחרתם (צמודות, או עד כמה מילים)':
      'With the distance you chose between each word and the next (adjacent, or up to a few words)',
    'בכל סדר, קרובות זו לזו': 'In any order, close to each other',
    'כל המילים, בטווח של מספר מילים שבוחרים': 'All the words, within a number of words you choose',
    'באותו משפט': 'In the same sentence',
    'בכל סדר ובכל מרחק, אבל באותו משפט': 'In any order and at any distance, but in the same sentence',
    'באותה פסקה': 'In the same paragraph',
    'הלכה, סעיף או דיבור המתחיל': 'A halacha, a se\'if or a dibur hamatchil',
    'באותו מסמך': 'In the same document',
    'פרק, סימן או תשובה': 'A chapter, a siman or a responsum',
    'איפה המילים צריכות להופיע:': 'Where the words must appear:',
    'איפה המילים צריכות להופיע': 'Where the words must appear',
    'כל המילים בטווח של עד': 'All the words within',
    'נסו:': 'Try:',
    'עוד {count} דוגמאות': '{count} more examples',
    'כמו שהגדרתי בבר אילן': 'As I set it in Bar-Ilan',
    'לפי מה שסימנתם בחלון "חיפוש קל" של בר אילן': 'Following what you checked in Bar-Ilan\'s "Easy search" window',
    'בדיוק כפי שנכתבו': 'Exactly as written',
    'המילים צמודות, בלי אותיות נוספות': 'The words adjacent, with no added letters',
    'עם תוספות': 'With additions',
    'בוחרים מה עוד יימצא': 'Choose what else will be found',
    'איך לחפש את המילים:': 'How to search for the words:',
    'איך לחפש את המילים': 'How to search for the words',
    'אותיות שימוש לפני המילה הראשונה': 'Prefix letters before the first word',
    'ו, ה, ב, כ, ל, מ, ש: "נר חנוכה" ימצא גם "בנר חנוכה"': 'ו, ה, ב, כ, ל, מ, ש: "נר חנוכה" also finds "בנר חנוכה"',
    'עד שתי מילים בין המילים': 'Up to two words between the words',
    '"נר חנוכה" ימצא גם "נר ראשון של חנוכה"': '"נר חנוכה" also finds "נר ראשון של חנוכה"',
    '"חנוכה" ימצא גם "חנכה"': '"חנוכה" also finds "חנכה"',
    'מילה או ביטוי בכל שדה. לכל מילה בוחרים איך לחפש אותה, ואפשר להוסיף לה מילים חלופיות ("או").':
      'A word or phrase in each field. For each word choose how to search for it, and you can add alternative words ("or").',
    'בבר אילן עצמו נשארו: חיפוש לפי ניקוד (בחיפוש הטבלאי, "ניקוד..."), ועריכת משפחות, חיפושים שמורים ושאילתות קודמות. משפחה וחיפוש שמור שהגדרתם שם אפשר לחפש מכאן ("איך לחפש את המילה").':
      'These remain in Bar-Ilan itself: searching by vowel points (in the tabular search, "ניקוד..."), and editing families, saved searches and previous queries. A family or saved search you defined there can be searched from here ("How to search for the word").',
    'ביטוי של כמה מילים מחופש כמו שנכתב. לחיפוש בצורות אחרות — מילה בכל שדה.':
      'A phrase of several words is searched as written. To search in other forms, put one word in each field.',
    'מקורות שבהם כל המילים מופיעות באותו משפט, בכל סדר:': 'Sources where all the words appear in the same sentence, in any order:',
    'מקורות שבהם כל המילים מופיעות באותה פסקה (הלכה, סעיף או דיבור המתחיל), בכל סדר:':
      'Sources where all the words appear in the same paragraph (a halacha, a se\'if or a dibur hamatchil), in any order:',
    'מקורות שבהם כל המילים מופיעות באותו מסמך (פרק, סימן או תשובה), בכל סדר:':
      'Sources where all the words appear in the same document (a chapter, a siman or a responsum), in any order:',
    'מקורות שבהם המילים "{words}" מופיעות צמודות, בסדר הזה, בדיוק כפי שנכתבו.':
      'Sources where the words "{words}" appear adjacent, in this order, exactly as written.',
    'מקורות שבהם מופיעה המילה "{words}" בדיוק כפי שנכתבה.': 'Sources where the word "{words}" appears exactly as written.',
    'מקורות שבהם מופיעות המילים "{words}", בסדר הזה, וגם:': 'Sources where the words "{words}" appear in this order, and also:',
    'מקורות שבהם מופיעה המילה "{words}", וגם:': 'Sources where the word "{words}" appears, and also:',
    'עם אותיות שימוש לפני המילה הראשונה (ו, ה, ב, כ, ל, מ, ש): "ו{word}", "ב{word}"':
      'with prefix letters before the first word (ו, ה, ב, כ, ל, מ, ש): "ו{word}", "ב{word}"',
    'עם עד שתי מילים אחרות בין המילים': 'with up to two other words between the words',
    'בכתיב מלא או חסר: מילה עם ו\' או י\' תימצא גם בלעדיהן': 'in full or defective spelling: a word with ו or י is also found without them',
    'נר חנוכה': 'Chanukah candle',
    'קריאת שמע': 'Kriat Shema',
    'מעשר כספים': 'Tithing money',
    'עדות אשה': 'A woman\'s testimony',
    'האם יש חיוב לתרום כליה לחולה מסוכן': 'Is there an obligation to donate a kidney to a dangerously ill patient',
    'פתיחת בית כנסת בבנין מגורים': 'Opening a synagogue in a residential building',
    'מצות ביקור חולים באמצעות הטלפון': 'Visiting the sick by telephone',
    'קניית ספרים ממעשר כספים': 'Buying books with tithe money',
    'האם חייבים כל השכנים להשתתף בהוצאות המעלית': 'Must all the neighbours share the cost of the elevator',
    'שליח ציבור וטעות, באותו משפט': 'Prayer leader and error, in the same sentence',
    'מעלית ושבת, באותה פסקה': 'Elevator and Shabbat, in the same paragraph',
    'צער בעלי חיים, או בקיצור צעב"ח': 'Tza\'ar ba\'alei chayim, or its abbreviation צעב"ח',
    'כל המילים באותו משפט, בכל סדר': 'All the words in the same sentence, in any order',
    'כל המילים באותה פסקה: הלכה, סעיף או דיבור המתחיל': 'All the words in the same paragraph: a halacha, a se\'if or a dibur hamatchil',
    'כל המילים באותו מסמך: פרק, סימן או תשובה': 'All the words in the same document: a chapter, a siman or a responsum',
    'ביטוי של כמה מילים, גם כחלופה': 'A phrase of several words, also as an alternative',
    'חיפוש בטקסט: איזה סוג חיפוש לבחור': 'Text search: which kind of search to choose',
    '"חיפוש רגיל" — כותבים מילים, ובר אילן מחפש אותן כמו ב"חיפוש קל" שלו. מתאים לרוב החיפושים. ב"איך לחפש את המילים" בוחרים: כמו שהגדרתם בבר אילן, בדיוק כפי שנכתבו, או עם תוספות — אותיות שימוש, עד שתי מילים ביניהן, כתיב מלא או חסר.':
      '"Regular search": write words, and Bar-Ilan searches for them as in its "Easy search". Suits most searches. Under "How to search for the words" choose: as you set it in Bar-Ilan, exactly as written, or with additions: prefix letters, up to two words between them, full or defective spelling.',
    '"חיפוש מתקדם" — כשצריך לדייק: מילה או ביטוי בכל שדה, צורות לכל מילה, מילים חלופיות, ואיפה המילים צריכות להופיע — צמודות, קרובות, או באותו משפט, פסקה או מסמך.':
      '"Advanced search": when you need precision. A word or phrase in each field, forms for each word, alternative words, and where the words must appear: adjacent, close, or in the same sentence, paragraph or document.',
    '"ניסוח חופשי" — כשלא יודעים באילו מילים המקור משתמש: כותבים שאלה או נושא במילים שלכם, למשל "האם מותר לנסוע באופניים בשבת".':
      '"Free wording": when you don\'t know which words the source uses. Write a question or topic in your own words, for example "האם מותר לנסוע באופניים בשבת".',
    'בכל סוג יש "נסו:" עם דוגמאות, ולחיצה על דוגמה ממלאת אותה. "מה יחופש" מסביר במילים בדיוק מה יחופש, עוד לפני שלוחצים "חיפוש בבר אילן".':
      'Each kind has "Try:" with examples, and clicking an example fills it in. "What will be searched" explains in words exactly what will be searched, before you click "Search in Bar-Ilan".',
    'חיפוש מתקדם, צעד אחר צעד': 'Advanced search, step by step',
    'כותבים את המילה הראשונה בשדה "מילה 1". אפשר גם ביטוי, למשל "צער בעלי חיים".':
      'Write the first word in the "Word 1" field. A phrase works too, for example "צער בעלי חיים".',
    'ב"איך לחפש את המילה" מסמנים אפשרות, או כמה יחד (מספיקה אחת מהן). למשל "אותיות שימוש לפניה": "נר" ימצא גם "הנר" ו"ובנר", ועם "התרגום לארמית" גם את המילה בארמית.':
      'Under "How to search for the word" tick an option, or several (any one is enough). For example "Prefix letters before it": "נר" also finds "הנר" and "ובנר", and with "The Aramaic translation" also the Aramaic word.',
    '"או מילה אחרת" מוסיף חלופה: "עץ", או "אילן", או "נטיעה". החלופה יכולה להיות גם ביטוי, למשל "צער בעלי חיים" או "צעב"ח".':
      '"Or another word" adds an alternative: "עץ", or "אילן", or "נטיעה". The alternative can also be a phrase, for example "צער בעלי חיים" or "צעב"ח".',
    '"הוספת מילה" מוסיף את המילה הבאה. ביניהן בוחרים מרחק: מיד אחריה, עד כמה מילים אחריה, או לפניה או אחריה.':
      '"Add a word" adds the next word. Between them choose a distance: right after it, up to a few words after it, or before or after it.',
    '"בלי המילה הזו" מוציא מקורות שבהם היא מופיעה. למשל "ישראל" בלי "בני ישראל".':
      '"Without this word" leaves out sources where it appears. For example "ישראל" without "בני ישראל".',
    'ב"איפה המילים צריכות להופיע" בוחרים: בסדר שכתבתם, בכל סדר וקרובות זו לזו, או באותו משפט, באותה פסקה (הלכה, סעיף, דיבור המתחיל) או באותו מסמך (פרק, סימן, תשובה).':
      'Under "Where the words must appear" choose: in the order you wrote, in any order and close to each other, or in the same sentence, the same paragraph (a halacha, se\'if or dibur hamatchil) or the same document (a chapter, siman or responsum).',
    '"כתיבה בתחביר של בר אילן" מציגה את השאילתה בתחביר שלו, ואפשר לערוך אותה ביד. המקרא שבתחתית הלשונית מסביר כל סימן.':
      '"Write in Bar-Ilan syntax" shows the query in its syntax, and you can edit it by hand. The legend at the bottom of the tab explains each sign.',
    'איפה לחפש, ואפשרויות': 'Where to search, and options',
    '"כל הספרים" — כמו "חיפוש בכל המאגרים" בבר אילן.': '"All books": like "Search all databases" in Bar-Ilan.',
    '"קטגוריות וספרים שאבחר" — בוחרים מהרשימה. הבחירה נשמרת גם בבר אילן.':
      '"Categories and books I choose": choose from the list. The selection is also kept in Bar-Ilan.',
    '"הבחירה שבבר אילן" — הספרים שכבר נבחרו בבר אילן, ב"המאגרים המשתתפים".':
      '"The selection in Bar-Ilan": the books already selected in Bar-Ilan, under "Participating databases".',
    'בחיפוש מתקדם: "כולל ראשי תיבות" — "צער בעלי חיים" ימצא גם "צעב"ח"; "לבחור צורות לפני התוצאות" — בר אילן פותח את "ניהול הצורות", ושם בוחרים אילו צורות ייכללו.':
      'In advanced search: "Include abbreviations": "צער בעלי חיים" also finds "צעב"ח"; "Choose forms before the results": Bar-Ilan opens "Forms management", where you choose which forms to include.',
    'התוצאות נפתחות בחלון של בר אילן, כמו חיפוש שנעשה בו. ההגדרות של בר אילן חוזרות אחרי החיפוש למה שהיו.':
      'The results open in Bar-Ilan\'s window, like a search made there. Bar-Ilan\'s settings return to what they were after the search.',
    'בבר אילן שבמחשב (מהדורה {edition}) לא נמצאה רשימת המחברים, ולכן החיפוש לפי שם המחבר אינו זמין.':
      'The list of authors was not found in the Bar-Ilan on this computer (edition {edition}), so searching by author name is not available.',
    'בבר אילן שבמחשב לא נמצאה רשימת המחברים, ולכן החיפוש לפי שם המחבר אינו זמין.':
      'The list of authors was not found in the Bar-Ilan on this computer, so searching by author name is not available.',
    'אפשר לחפש לפי שם הספר. למשל: אבני נזר, חתם סופר, רא"ש יבמות.':
      'You can search by book title. For example: אבני נזר, חתם סופר, רא"ש יבמות.',
    'הכי פשוט: כותבים מילים, ובר אילן מחפש אותן כמו ב"חיפוש קל" שלו. מתאים לרוב החיפושים — ביטוי, שם, או כמה מילים שמופיעות יחד.':
      'The simplest: write words, and Bar-Ilan searches for them as in its "Easy search". Suits most searches: a phrase, a name, or a few words that appear together.',
    'כשצריך לדייק: לכל מילה בוחרים צורות (עם אותיות שימוש, כתיב מלא או חסר, כל השורש), מוסיפים מילים חלופיות, וקובעים איפה המילים צריכות להופיע — צמודות, קרובות, או באותו משפט, פסקה או מסמך.':
      'When you need precision: for each word choose forms (with prefix letters, full or defective spelling, the whole root), add alternative words, and set where the words must appear: adjacent, close, or in the same sentence, paragraph or document.',
    'כשלא יודעים באילו מילים המקור משתמש: כותבים שאלה או נושא במילים שלכם, ובר אילן מחפש מקורות שעוסקים בזה. המקורות הרלוונטיים בדרך כלל בראש הרשימה.':
      'When you don\'t know which words the source uses: write a question or topic in your own words, and Bar-Ilan looks for sources that deal with it. The relevant sources are usually at the top of the list.',

    // ---- 0.6.2: הסיכום של בר אילן אחרי חיפוש
    'סיכום התוצאות לפי מאגרים': 'Results summary by database',
    'אחרי חיפוש בבר אילן נפתח חלון קטן עם מספר התוצאות, ובו "הרחבה" לפירוט לפי מאגרים. כשהמתג כבוי, החלון נסגר מיד ונשאר רק חלון התוצאות.':
      'After a search, Bar-Ilan opens a small window with the number of results, and "Expand" breaks them down by database. When this is off, that window closes right away and only the results window stays.',
    'שירות בר אילן שבמחשב ישן ואינו מכיר את ההגדרה הזו, ולכן הסיכום תמיד נפתח. כדאי להוריד את הגרסה החדשה.':
      'The Bar-Ilan service on this computer is old and does not know this setting, so the summary always opens. Downloading the new version is recommended.',

    // ---- 0.6.3: קודם באוצריא באיתור מקום
    'נפתח באוצריא: {place}': 'Opened in Otzaria: {place}',
    'בבר אילן בכל זאת': 'Open in Bar-Ilan anyway',
    'איתור מקום: קודם באוצריא': 'Locate: Otzaria first',
    'בלשונית "איתור מקום", מקום שקיים באוצריא נפתח באוצריא, ובר אילן נפתח רק כשהמקום חסר שם. אחרי פתיחה באוצריא אפשר ללחוץ "בבר אילן בכל זאת".':
      'In the "Locate" tab, a place that exists in Otzaria opens in Otzaria, and Bar-Ilan opens only when the place is missing there. After it opens in Otzaria you can press "Open in Bar-Ilan anyway".',
    'כדי להשתמש בזה צריך להדליק בהגדרות ← כלים ← "בר אילן" ← "ניהול הרשאות" את ההרשאות "רשימת ספרים" ו"פתיחת ספרים וניהול כרטיסיות".':
      'To use this, turn on the permissions "רשימת ספרים" and "פתיחת ספרים וניהול כרטיסיות" in Settings → Tools → "בר אילן" → "ניהול הרשאות".',

    // ---- 0.6.3: השלמת המחברים (בר אילן 29 ו-32)
    'הוספת שמות המחברים לא הושלמה: {reason}': 'Adding the author names did not finish: {reason}',
    'אפשר עכשיו להוסיף לרשימת הספרים את שמות המחברים מבר אילן, כדי לחפש גם לפי מחבר. זה לוקח כמה דקות, בלי לקרוא את כל הרשימה מחדש.':
      'You can now add the author names from Bar-Ilan to the book list, so you can also search by author. It takes a few minutes, without reading the whole list again.',
    'קורא מבר אילן את שמות הספרים, כדי להוסיף להם מחברים…': 'Reading the book names from Bar-Ilan, to add their authors…',
    'מוסיף לרשימת הספרים את שמות המחברים. בינתיים החיפוש עובד כרגיל, ופתיחת ספרים תתאפשר בסיום.':
      'Adding the author names to the book list. Search works as usual meanwhile, and opening books will be possible when it is done.',
    'הוספת המחברים': 'Add the authors',
    'הוספת שמות המחברים התחילה': 'Adding the author names started',
    'שמות המחברים נוספו: ל-{books} יש עכשיו מחבר': 'The author names were added: {books} now have an author',
    'הוספת שמות המחברים בוטלה': 'Adding the author names was cancelled',

    // ---- 0.6.3: שורת החיפוש בתחביר של בר אילן, וחיפוש גם באוצריא
    'חיפוש גם באוצריא': 'Also search in Otzaria',
    'אותן מילים נפתחות גם בחיפוש של אוצריא, בכרטיסייה משלו, כולל מה שהחיפוש שם כולל. חל על חיפוש מהלשונית הזו; חיפוש שמגיע מאוצריא כבר פתוח שם.':
      'The same words also open in Otzaria search, in a tab of their own, including whatever that search covers. Applies to a search from this tab; a search that arrives from Otzaria is already open there.',
    'כדי להשתמש בזה צריך להדליק בהגדרות ← כלים ← "בר אילן" ← "ניהול הרשאות" את ההרשאה "פתיחת ספרים וניהול כרטיסיות".':
      'To use this, turn on the permission "פתיחת ספרים וניהול כרטיסיות" in Settings → Tools → "בר אילן" → "ניהול הרשאות".',
    'חיפוש בבר אילן ובאוצריא': 'Search in Bar-Ilan and Otzaria',

    // ---- 0.6.4: חיפוש באוצריא קודם, ואיתור מקום
    'חיפוש באוצריא קודם': 'Search in Otzaria first',
    'חיפוש מדיאלוג החיפוש של אוצריא עם "חיפוש בבר אילן" רץ קודם באוצריא. אם נמצאו תוצאות הן נפתחות שם, ובבר אילן מחפשים רק כשלא נמצא דבר. אחרי שהתוצאות נפתחו, "להמשיך בבר אילן" בתוצאות מעביר את אותו חיפוש לבר אילן.':
      'A search from the Otzaria search dialog with "Search in Bar-Ilan" runs in Otzaria first. If results are found they open there, and Bar-Ilan is searched only when nothing was found. Once the results have opened, "Continue in Bar-Ilan" (להמשיך בבר אילן) in them passes the same search to Bar-Ilan.',
    'כדי להשתמש בזה צריך להדליק בהגדרות ← כלים ← "בר אילן" ← "ניהול הרשאות" את ההרשאות "חיפוש טקסט מלא" ו"פתיחת ספרים וניהול כרטיסיות".':
      'To use this, turn on the permissions "חיפוש טקסט מלא" and "פתיחת ספרים וניהול כרטיסיות" in Settings → Tools → "בר אילן" → "ניהול הרשאות".',
    'בודק אם אוצריא מוצאת תוצאות…': 'Checking whether Otzaria finds results…',
    'אוצריא לא מצאה תוצאות, ולכן החיפוש הועבר לבר אילן.': 'Otzaria found no results, so the search was passed to Bar-Ilan.',
    'אוצריא מצאה תוצאות, והן נפתחו בכרטיסיית חיפוש שלה, ולכן החיפוש לא הועבר לבר אילן. כדי לחפש גם בבר אילן, לוחצים "חיפוש בבר אילן".':
      'Otzaria found results and they opened in a search tab of its own, so the search was not passed to Bar-Ilan. To search Bar-Ilan too, press "Search in Bar-Ilan".',
    // ---- 0.8.0: הערות אישיות מבר אילן
    'הערות': 'Notes',
    'ההערות האישיות שכתבת בבר אילן. אפשר לעיין בהן כאן ולהעתיק אותן לאוצריא.':
      'The personal notes you wrote in Bar-Ilan. Browse them here and copy them to Otzaria.',
    'שירות בר אילן שבמחשב ישן ואינו מכיר את ההערות. כדאי להוריד את הגרסה החדשה.':
      'The Bar-Ilan service on this computer is old and does not know about notes. You should download the new version.',
    'לא נמצאו הערות אישיות בבר אילן.': 'No personal notes were found in Bar-Ilan.',
    'אם כתבת הערות, ייתכן שהן נשמרו בהתקנה אחרת של בר אילן או בחשבון משתמש אחר במחשב.':
      'If you wrote notes, they may have been saved in another Bar-Ilan installation or in another user account on this computer.',
    'קריאת ההערות נכשלה.': 'Reading the notes failed.',
    'ניסיון חוזר': 'Try again',
    'קורא את ההערות…': 'Reading the notes…',
    'אין הערות להצגה.': 'There are no notes to show.',
    'לא נמצאו הערות שמתאימות לחיפוש.': 'No notes match the search.',
    'נמצאו {found} מתוך {all} הערות': 'Found {found} of {all} notes',
    '{count} הערות': '{count} notes',
    'הקובץ עודכן: {date}': 'File updated: {date}',
    'ההערות שלי': 'My notes',
    'עוד הערות': 'More notes',
    'חיפוש בהערות': 'Search the notes',
    'הערה בלי מראה מקום': 'Note without a source reference',
    'איתור בבר אילן': 'Locate in Bar-Ilan',
    'העתקה לאוצריא': 'Copy to Otzaria',
    'אפשר להעתיק את ההערות לאוצריא. כל הערה נכתבת בספר ובמקום שמתאימים לה, ובבר אילן היא נשארת כמו שהייתה.':
      'You can copy the notes to Otzaria. Each note is written in the matching book and place, and in Bar-Ilan it stays as it was.',
    'כדי להעתיק הערות צריך לאשר לתוסף, בהגדרות אוצריא ← כלים ← "בר אילן" ← "ניהול הרשאות", את ההרשאות "צפייה בהערות", "עריכת הערות" ו"רשימת ספרים".':
      'To copy notes, allow the plugin the permissions "View notes", "Edit notes" and "Book list" in Otzaria settings → Tools → "Bar-Ilan" → "Manage permissions".',
    'בדיקת ההתאמה': 'Check the match',
    'ביטול ההעתקה הקודמת': 'Undo the previous copy',
    '{count} הערות הועתקו בעבר.': '{count} notes were copied before.',
    'ההעתקה בוטלה: נמחקו מאוצריא {removed} הערות. {kept} נשארו כי שונו באוצריא או שהספר לא נמצא.':
      'Copy undone: {removed} notes were deleted from Otzaria. {kept} stayed because they were edited in Otzaria or the book was not found.',
    'ההעתקה בוטלה: נמחקו מאוצריא {removed} הערות.': 'Copy undone: {removed} notes were deleted from Otzaria.',
    'בודק איפה כל הערה שייכת באוצריא…': 'Checking where each note belongs in Otzaria…',
    'מעתיק הערות…': 'Copying notes…',
    'מבטל את ההעתקה…': 'Undoing the copy…',
    'עצירה': 'Stop',
    'עוצר…': 'Stopping…',
    '{done} מתוך {total}': '{done} of {total}',
    'נקראו {count} הערות': 'Read {count} notes',
    'נבדקו {total} הערות. {matched} אפשר להעתיק לאוצריא.':
      'Checked {total} notes. {matched} can be copied to Otzaria.',
    'הסתרת ספרי היעד': 'Hide the destination books',
    'לאילו ספרים יועתקו? ({count})': 'Which books will they go to? ({count})',
    'ספר שזוהה לא נכון? מכבים אותו, ולא יועתקו אליו הערות.':
      'A book was matched wrong? Turn it off and no notes will be copied into it.',
    '{count} הערות. בבר אילן: {place}': '{count} notes. In Bar-Ilan: {place}',
    '{count} מהן יוצמדו לכותרת של הפרק או הדף, כי את השורה המדויקת אוצריא לא זיהתה.':
      '{count} of them will be attached to the chapter or page heading, because Otzaria did not recognize the exact line.',
    '{count} הערות כבר הועתקו בעבר, ולא יועתקו שוב.':
      '{count} notes were already copied before and will not be copied again.',
    '{count} הערות לא יועתקו לאוצריא. למה?': '{count} notes will not be copied to Otzaria. Why?',
    'הערה אינה מועתקת כשאי אפשר לדעת בוודאות לאיזה ספר ומקום באוצריא היא שייכת: טוב יותר לדלג עליה מאשר לכתוב אותה במקום שגוי. בבר אילן היא נשארת כרגיל.':
      'A note is not copied when it is impossible to tell for certain which book and place in Otzaria it belongs to: skipping it is better than writing it in the wrong place. It stays in Bar-Ilan as usual.',
    'זו העתקה: שום הערה לא נמחקת ולא משתנה בבר אילן. כל הערה מועתקת מתחילה בשורה "{marker}" עם התאריך שבו נכתבה בבר אילן.':
      'This is a copy: no note is deleted or changed in Bar-Ilan. Each copied note starts with the line "{marker}" and the date it was written in Bar-Ilan.',
    'העתקת {count} הערות': 'Copy {count} notes',
    'הועתקו {added} הערות. {failed} לא הועתקו, אפשר לנסות שוב.':
      'Copied {added} notes. {failed} were not copied; you can try again.',
    'הועתקו {added} הערות לאוצריא.': 'Copied {added} notes to Otzaria.',
    'ההערות מופיעות בספרים באוצריא, וכל אחת מתחילה ב"{marker}". בבר אילן הן נשארות כמו שהיו.':
      'The notes appear in the books in Otzaria, each starting with "{marker}". In Bar-Ilan they stay as they were.',
    'ביטול ההעתקה': 'Undo copy',
    'ההערות נכתבו, אך לא נשמר רישום שלהן, ולכן לא ניתן יהיה לבטל את הייבוא.':
      'The notes were written, but no record of them was saved, so the import cannot be undone.',
    'לתוסף אין הרשאה לקרוא או לכתוב הערות באוצריא. אפשר לאשר אותה בהגדרות התוסף באוצריא.':
      'The plugin has no permission to read or write notes in Otzaria. You can allow it in the plugin settings in Otzaria.',
    'אין להערה מראה מקום': 'The note has no source reference',
    'אוצריא לא מצאה את המקום': 'Otzaria did not find the place',
    'אוצריא לא בטוחה איזה ספר': 'Otzaria is not sure which book',
    'הקריאה לאוצריא נכשלה': 'The call to Otzaria failed',
    // ---- 0.8.0: ביוגרפיות מבר אילן
    'ביוגרפיה': 'Biography',
    'קורא את הביוגרפיה מבר אילן. בפעם הראשונה זה לוקח כדקה, כי בר אילן נפתחת ברקע.':
      'Reading the biography from Bar-Ilan. The first time takes about a minute, because Bar-Ilan opens in the background.',
    'קריאת הביוגרפיה נכשלה.': 'Reading the biography failed.',
    'אין בבר אילן ביוגרפיה לספר הזה.': 'Bar-Ilan has no biography for this book.',
    'קריאת כל הביוגרפיות מראש': 'Read all biographies in advance',
    'נשמרו {stored} מתוך {total}': '{stored} of {total} saved',
    'קורא ברקע, לאט ובלי להפריע.': 'Reading in the background, slowly and without getting in the way.',
    'עוצר אחרי המאמר הנוכחי.': 'Stopping after the current article.',
    'עכשיו: {title}': 'Now: {title}',
    'כל הביוגרפיות שמורות במחשב.': 'All biographies are saved on this computer.',
    'נעצר. אפשר להמשיך מאותו מקום.': 'Stopped. You can continue from where it stopped.',
    'הקריאה נעצרה.': 'The reading stopped.',
    'ברירת המחדל: ביוגרפיה נקראת רק כשלוחצים על "ביוגרפיה". כאן אפשר לקרוא את כולן ברקע, כדי שיופיעו מיד. זה לוקח כחצי שעה, בלי להפריע, ואפשר לעצור ולהמשיך בכל רגע.':
      'By default a biography is read only when you press "Biography". Here you can read all of them in the background so they appear instantly. It takes about half an hour, does not get in the way, and you can stop and continue at any time.',
    '{count} לא נקראו.': '{count} could not be read.',
    'הבקשה נכשלה.': 'The request failed.',
    'המשך': 'Continue',
    'כפתורים בשדות החיפוש': 'Buttons in the search fields',
    'קיצורי מקלדת':
      'Keyboard shortcuts',
    'התוסף מוסיף: {list}. כל אחד אפשר לשנות או לבטל בהגדרות אוצריא ← קיצורי מקשים ← "קיצורי תוספים".':
      'The plugin adds: {list}. Each one can be changed or removed in Otzaria settings → Keyboard shortcuts → "Plugin shortcuts".',
    'קיצורי המקלדת של התוסף כבויים. כדי להפעיל: הגדרות אוצריא ← כלים ← בר אילן ← "ניהול הרשאות" ← הדליקו "קיצורי מקלדת".':
      'The plugin keyboard shortcuts are off. To turn them on: Otzaria settings → Tools → Bar-Ilan → Manage permissions → turn on "Keyboard shortcuts".',
    'הלשונית "בר אילן" באוצריא':
      'The "Bar-Ilan" tab in Otzaria',
    'אפשר להסתיר את התוסף מהממשק, או להסיר אותו מסרגל הניווט: הגדרות אוצריא ← כלים.':
      'You can hide the plugin from the menu, or unpin it from the navigation bar: Otzaria settings → Tools.',
    'חיפוש הטקסט המסומן בבר אילן':
      'Search the selected text in Bar-Ilan',
    'פתיחת לשונית בר אילן':
      'Open the Bar-Ilan tab',
    'בר אילן: ספרים':
      'Bar-Ilan: Books',
    'בר אילן: חיפוש בטקסט':
      'Bar-Ilan: Text search',
    'בר אילן: איתור מקום':
      'Bar-Ilan: Find a place',
    '"מקור הספרים" באיתור הספרים נעלם כשמכבים את "ספרי בר אילן בחיפוש הספרייה". את "בבר אילן" (בחיפוש בטקסט ובאיתור מקור), ואת שניהם יחד: הגדרות אוצריא ← כלים ← בר אילן ← "ניהול הרשאות" ← כבו את "כפתורים בשדות החיפוש".':
      '"Book source" in the book finder disappears when you turn off "Bar-Ilan books in library search". To remove "In Bar-Ilan" (in full-text search and source finder), or both: Otzaria settings → Tools → Bar-Ilan → Manage permissions → turn off "Buttons in the search fields".',
  };
})(typeof self !== 'undefined' ? self : globalThis);
