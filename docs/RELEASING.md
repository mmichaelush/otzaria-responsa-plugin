# שחרור גרסה

למתחזקים: מה מעלים, איך מתייגים, ומה ה-CI עושה לבד.

## 1. מספר הגרסה

שלושה מקומות, **אותו מספר**:

| איפה | מה |
|---|---|
| `plugin/manifest.json` | `version` |
| `helper/lib/src/server/helper_service.dart` | `HelperService.serverVersion` |
| המתקין | לא נערך ידנית: `installer/build.ps1` קורא את הגרסה מהמניפסט ומעביר `/DAppVersion` |

- **`build.ps1` נכשל** אם השירות והמניפסט שונים, וב-CI גם אם התג אינו `v<version>`.
- **`CHANGELOG.md`:** סעיף `## X.Y.Z` בראש הקובץ, עם מה שהשתנה בתוסף ובשירות.
- **שינוי שובר בפרוטוקול:** מעלים גם את `apiVersion` בשני הצדדים (ראו `docs/PROTOCOL.md`).
- **החנות מקבלת רק גרסה גבוהה מזו שכבר בה.** תג עם אותה גרסה לא יפורסם שם.
- **`minAppVersion`:** ה-CI קורא אותו מהמניפסט ומעביר לוולידטור. אין מה לעדכן ב-workflow.
- **צילומי המסך לחנות** ב-`.github/store-screenshots.txt`, בסדר ההצגה.

## 2. תיוג

על הקומיט ב-`main` שבו הגרסה כבר עודכנה:

```sh
git tag v0.2.0
git push origin v0.2.0
```

### גרסה שתלויה ב-PR של אוצריא

גרסה שדורשת API שעוד לא יצא באוצריא (`minAppVersion` גבוה מהגרסה הרשמית האחרונה) אינה מתויגת ידנית. היא ממתינה בענף `release/X.Y.Z`, ו-`release-gate.yml` מפרסם אותה בזמן:

1. **`.github/release-gate.json` ב-`main`:** הגרסה, הענף וה-PR-ים באוצריא שהיא תלויה בהם.

   ```json
   { "version": "0.5.0", "branch": "release/0.5.0", "otzaria": "Otzaria/otzaria", "pulls": [1655, 1762] }
   ```

2. **כל שלוש שעות** (`.github/release-gate.sh`) נבדק שכל ה-PR-ים מוזגו, ושיש גרסה רשמית של אוצריא שכוללת את כולם: לא Pre-release, ולא נמוכה מ-`minAppVersion` שבענף.
3. **כשהכול מוכן:** נוצר התג `vX.Y.Z` על ראש הענף, `main` מתקדם אליו (fast-forward בלבד; אחרת אזהרה, והפרסום ממשיך), ו-`ci.yml` רץ על התג. תג שנוצר ב-`GITHUB_TOKEN` אינו מפעיל workflows בעצמו, ולכן השער מפעיל את `ci.yml` במפורש.

- **מה חסר:** ב-Summary של כל ריצה (Actions ← Release gate).
- **בדיקה ידנית:** Actions ← Release gate ← Run workflow, עם "בדיקה בלבד". אותה בדיקה מקומית: `DRY_RUN=1 GITHUB_REPOSITORY=mmichaelush/otzaria-responsa-plugin bash .github/release-gate.sh`.
- **תיקון לגרסה הממתינה** נדחף לענף שלה. השער מפרסם את הראש שלו, ו-CI רץ על כל push ל-`release/**`.
- **אחרי הפרסום** מעדכנים את `release-gate.json` לגרסה הבאה, או מרוקנים את `version`.
- **`ci.yml` זהה בכל הענפים.** `GITHUB_TOKEN` אינו רשאי לדחוף שינוי ב-workflow, ולכן `main` מתקדם רק כשאין הבדל ב-`.github/workflows`. שינוי ב-workflow נכנס קודם ל-`main`, והענף עובר rebase עליו.
- **GitHub משבית תזמון** במאגר שלא היה בו שינוי 60 יום. אז מפעילים את ה-workflow מחדש בלשונית Actions.

## 3. מה ה-CI עושה בתג

| job | מה |
|---|---|
| `helper`, `plugin` | בדיקות, והוולידטור הרשמי בלי פרסום |
| `installer` | `build.ps1`: השירות, קובץ התוסף (דרך הוולידטור, ב-commit נעול) ושני המתקינים (NSIS). אחריו `test-installer.ps1` (התקנה, זיהוי, שדרוג והסרה אמיתיים), ואישור בנייה (`attest-build-provenance`) |
| `release` | GitHub Release עם `OtzariaResponsa-Setup-X.Y.Z.exe`, `OtzariaResponsa-Service-X.Y.Z.exe` (שירות בלבד), עותקים בשם קבוע של שניהם, ו-`OtzariaResponsa.otzplugin` |
| `store` | **כבוי** (משתנה `STORE_DIRECT_PUBLISH`): החנות חוסמת עדכון ישיר לתוסף עם שירות. ראו "הגשה לחנות" |

- **קישורים קבועים לגרסה האחרונה** (בתוסף: `Domain.Links`):
  - עם התוסף: `https://github.com/mmichaelush/otzaria-responsa-plugin/releases/latest/download/OtzariaResponsa-Setup.exe`
  - שירות בלבד: `https://github.com/mmichaelush/otzaria-responsa-plugin/releases/latest/download/OtzariaResponsa-Service.exe`
- **ב-PR וב-push ל-`main` או ל-`release/**` אין פרסום.** אישור הבנייה נוצר גם ב-push, כדי שאפשר לבדוק אותו לפני התג.

### הגשה לחנות (תוסף עם שירות)

התוסף בחנות הוא "תוסף עם שירות", ולכן גרסאות מגישים בטופס `https://otzaria.org/plugins/6abfbb96f4aadb0d88fd755a/service`, ולא דרך ה-CI. ההנחיות המלאות: `docs/service-plugins/DEVELOPERS.he.md` במאגר האתר.

**חנות אוצריא מתחילה בדיקת שירות פעם ב-21 יום**, ולכן מגישים רק אחרי ש-CI של התג עבר.

| שדה | ערך |
|---|---|
| קובץ התוסף | `OtzariaResponsa.otzplugin` מה-Release |
| גרסת שירות / טווח תאימות | `X.Y.Z` / מ-`X.Y.Z`, ללא תקרה רק אם אכן כך |
| מקור | `mmichaelush/otzaria-responsa-plugin` + ה-commit המלא של התג (`git rev-list -n1 vX.Y.Z`) |
| מתקין | **`OtzariaResponsa-Setup-X.Y.Z.exe`** (עם התוסף; "שירות בלבד" אינו מתקבל), Windows, x64, Windows 10 |
| פורט זיהוי | `39700` |
| נתיב התוסף בתוך המתקין | `OtzariaResponsa.otzplugin` |
| קישור Release | `https://github.com/mmichaelush/otzaria-responsa-plugin/releases/download/vX.Y.Z/OtzariaResponsa-Setup-X.Y.Z.exe` |
| הוראות הסרה | הגדרות Windows ← אפליקציות מותקנות ← "שירות בר אילן לאוצריא" ← הסרת התקנה |

לפני ההגשה: `gh attestation verify OtzariaResponsa-Setup-X.Y.Z.exe --repo mmichaelush/otzaria-responsa-plugin`.

עדכון שנוגע בתוסף בלבד (השירות לא השתנה) אפשר להגיש כ"עדכון תוסף בלבד", אבל רק אחרי שאושר שירות אחד.

## 4. הגדרה חד-פעמית של החנות

נדרש רק ל-`store` הישיר (כבוי כרגע).

1. **סודות:** `OTZARIA_USER` ו-`OTZARIA_PASSWORD` של חשבון החנות. ב-GitHub: Settings ← Secrets and variables ← Actions ← New repository secret. או משורת הפקודה (הערך נשאל בהקלדה):

   ```sh
   gh secret set OTZARIA_USER -R mmichaelush/otzaria-responsa-plugin
   gh secret set OTZARIA_PASSWORD -R mmichaelush/otzaria-responsa-plugin
   ```

   בלי הסודות `store` רק מאמת, ורושם ב-Summary איך להוסיף אותם.

2. **הפרסום הראשון** יוצר את התוסף בחנות, עם צילום המסך `docs/images/plugin-search.png`. הוא **ממתין לאישור מנהל** (`pending-approval=true`). עדכוני גרסה אחריו עולים מיד.

3. **אחרי הפרסום הראשון:** מגדירים את משתנה המאגר `OTZARIA_PLUGIN_ID` למזהה הרשומה בחנות. המזהה מופיע בלוג של `store` ("מזהה התוסף החדש בחנות"), ובכתובת `https://otzaria.org/plugins/<id>`. כך העדכונים הולכים לרשומה הזו, ולא תלויים בזיהוי לפי ה-id שבמניפסט.

   Settings ← Secrets and variables ← Actions ← Variables, או:

   ```sh
   gh variable set OTZARIA_PLUGIN_ID -R mmichaelush/otzaria-responsa-plugin --body <id>
   ```

## 5. איך המתקין מחליט אם להתקין את התוסף

(המתקין "שירות בלבד" לא מתקין ולא מציע את התוסף בכלל.)

המתקין מתקין את השירות תמיד. את התוסף הוא רק **מציע**, בתיבת סימון במסך הסיום. התיבה פותחת את `OtzariaResponsa.otzplugin` באוצריא, ואוצריא מציגה את חלון ההתקנה שלה.

- **מה נבדק:** התיקיות שבתוך `%APPDATA%\otzaria\plugins\installed\com.otzaria-responsa\`. אוצריא שומרת כל גרסה בתיקייה משלה (`.release-<hash>`, ובגרסאות ישנות `current`) ולא מסמנת איזו פעילה. מכל אחת נקרא `version` מ-`manifest.json`.

| מצב | מסך הסיום |
|---|---|
| **אחת התיקיות בגרסת המתקין** | אין תיבה. "התוסף כבר מותקן ומעודכן" |
| **יש מניפסט בגרסה אחרת** | תיבה מסומנת: "לעדכן את התוסף באוצריא לגרסה X (מומלץ)" |
| **אין מניפסט** (גם תיקייה ריקה שנשארת אחרי הסרה) | תיבה מסומנת: "להתקין את התוסף באוצריא (מומלץ)" |
| **אוצריא לא נמצאה** | אין תיבה. הודעה עם הנתיב לקובץ התוסף |

- **גרסת התוסף שווה לגרסת המתקין,** כי הם יוצאים יחד. לכן ההשוואה היא מול `AppVersion`.
- **מסך הסיום מזכיר את ההרשאה** שאוצריא מציעה כבויה: הגדרות אוצריא ← כלים ← "בר אילן" ← "ניהול הרשאות" ← "הוספת רכיבים לתוכנה". אין עוד "הפעלה ברקע לפי אירוע": לתוסף אין מנוע רקע מ-0.5.0.
- **בהתקנה שקטה** (`/VERYSILENT`) אין מסך סיום, ולכן גם אין הצעה.
