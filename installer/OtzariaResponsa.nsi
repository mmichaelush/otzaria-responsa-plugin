; מתקין אחד לשירות בר אילן ולתוסף. נבנה ב-installer/build.ps1, שמכין את
; installer/staging (השירות כתוכנת GUI, sqlite3.dll וקובץ התוסף).
;
; NSIS ולא Inno: חנות אוצריא מחלצת את קובץ התוסף מתוך המתקין עם 7-Zip
; ומשווה אותו לתוסף שהוגש, ו-7-Zip אינו פותח מתקיני Inno.
;
; עם /DLITE נבנה מתקין "שירות בלבד": בלי קובץ התוסף ובלי להציע אותו, למי
; שמתקין את התוסף מחנות אוצריא. אותה תיקייה ואותו רישום, ולכן אחד משדרג את
; השני.
;
; התקנה למשתמש בלבד, בלי הרשאות מנהל. השירות **אינו** שירות Windows: שירות
; רץ ב-Session 0 ולא רואה את חלונות בר אילן, ולכן הוא מופעל בכניסה למשתמש.
;
; הסרה: uninstall.exe [/S] [/MODE=update|regular|full]. שקט בלי /MODE הוא
; "לצורך עדכון", כדי שהסרה לקראת התקנה מחדש לעולם לא תמחק נתונים.

Unicode true

!include "MUI2.nsh"
!include "nsDialogs.nsh"
!include "LogicLib.nsh"
!include "FileFunc.nsh"
!include "WordFunc.nsh"
!include "x64.nsh"

!ifndef APP_VERSION
  !define APP_VERSION "0.0.0"
!endif
; minAppVersion של התוסף בשלושה חלקים: אוצריא ישנה ממנו מסרבת להתקין אותו.
!ifndef MIN_APP_VERSION3
  !define MIN_APP_VERSION3 "0.0.0"
!endif
; ה-id שבמניפסט: שם התיקייה שאוצריא מתקינה אליה את התוסף.
!ifndef PLUGIN_ID
  !define PLUGIN_ID "com.otzaria-responsa"
!endif

!define APP_NAME "שירות בר אילן לאוצריא"
!define HELPER "responsa_helper.exe"
!define PLUGIN_FILE "OtzariaResponsa.otzplugin"
!define RUN_KEY "Software\Microsoft\Windows\CurrentVersion\Run"
!define APPROVED_KEY "Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run"
!define RUN_VALUE "OtzariaResponsa"
!define UNINSTALL_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\OtzariaResponsa"
; ההתקנה של גרסאות עד 0.8.2 (Inno Setup), שמוסרת לפני ההתקנה.
!define INNO_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\{8C1E4D2A-5B7F-4E3A-9C61-2F0B7A9D4E15}_is1"
; מזהה ההתקנה של אוצריא עצמה (ממתקין ה-Inno שלה).
!define OTZARIA_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\{EEC4F712-CD05-4D15-A753-509E840A51A5}_is1"
!define SHORTCUT "$SMPROGRAMS\הפעלת שירות בר אילן לאוצריא.lnk"
; הנתונים של השירות (helper_paths.dart): הקטלוג, היומן ועוד.
!define DATA_DIR "$LOCALAPPDATA\OtzariaResponsa"
!define APP_DIR "$LOCALAPPDATA\Programs\OtzariaResponsa"
!define PLUGIN_ROOT "$APPDATA\otzaria\plugins\installed\${PLUGIN_ID}"
!define LOG_FILE "$TEMP\OtzariaResponsa-Setup.log"
!define MB_HE "MB_RTLREADING|MB_RIGHT"
!define NL "$\r$\n"

Name "${APP_NAME}"
!ifdef LITE
  OutFile "output\OtzariaResponsa-Service-${APP_VERSION}.exe"
!else
  OutFile "output\OtzariaResponsa-Setup-${APP_VERSION}.exe"
!endif
InstallDir "${APP_DIR}"
RequestExecutionLevel user
; בלי דחיסה: חנות אוצריא מחלצת את התוסף ב-7-Zip ודוחה מתקין שלא לכל קובץ בו
; יש גודל ידוע מראש. בדחיסת SOLID אין גודל לקובץ האחרון, ובדחיסה רגילה אין
; לאף קובץ דחוס (0.8.3 נדחתה כך). test-installer.ps1 בודק את זה.
SetCompress off
ManifestDPIAware true
BrandingText "${APP_NAME} ${APP_VERSION}"

Var OtzariaExe
Var PluginFound
Var PluginCurrent
Var FinishText
Var RunText
Var ShowRun
Var Mode
Var RadioUpdate
Var RadioRegular
Var RadioFull
Var PluginRemoved
Var PluginKept
Var DataRemoved
Var DataLeft

!define MUI_ICON "icon.ico"
!define MUI_UNICON "icon.ico"
!define MUI_WELCOMEFINISHPAGE_BITMAP "welcome.bmp"
!define MUI_ABORTWARNING

!define MUI_WELCOMEPAGE_TITLE "${APP_NAME} ${APP_VERSION}"
!ifdef LITE
  !define MUI_WELCOMEPAGE_TEXT "ההתקנה מחברת את אוצריא לתוכנת פרויקט השו$\"ת של בר אילן שמותקנת במחשב, כדי לחפש בה ספרים ולפתוח אותם. התוסף מיועד למי שרכש כדין רישיון לבר אילן.${NL}${NL}מותקן רק הרכיב הקטן שרץ ברקע ומדבר עם בר אילן. את התוסף עצמו מתקינים מחנות התוספים של אוצריא. לא נדרשות הרשאות מנהל, ותוכן הספרים אינו מועתק ואינו יוצא מהמחשב."
!else
  !define MUI_WELCOMEPAGE_TEXT "ההתקנה מחברת את אוצריא לתוכנת פרויקט השו$\"ת של בר אילן שמותקנת במחשב, כדי לחפש בה ספרים ולפתוח אותם. התוסף מיועד למי שרכש כדין רישיון לבר אילן.${NL}${NL}מותקן רכיב קטן שרץ ברקע ומדבר עם בר אילן, ובסוף תוצע התקנת התוסף באוצריא. לא נדרשות הרשאות מנהל, ותוכן הספרים אינו מועתק ואינו יוצא מהמחשב."
!endif
!define MUI_PAGE_CUSTOMFUNCTION_LEAVE WelcomeLeave
!insertmacro MUI_PAGE_WELCOME

!insertmacro MUI_PAGE_INSTFILES

!define MUI_FINISHPAGE_TITLE "ההתקנה הסתיימה"
!define MUI_FINISHPAGE_TEXT_LARGE
!define MUI_FINISHPAGE_TEXT "$FinishText"
!ifndef LITE
  !define MUI_FINISHPAGE_RUN
  !define MUI_FINISHPAGE_RUN_TEXT "$RunText"
  !define MUI_FINISHPAGE_RUN_FUNCTION InstallPlugin
  !define MUI_PAGE_CUSTOMFUNCTION_SHOW FinishShow
!endif
!insertmacro MUI_PAGE_FINISH

UninstPage custom un.ModePage un.ModePageLeave
!insertmacro MUI_UNPAGE_INSTFILES

!insertmacro MUI_LANGUAGE "Hebrew"

VIProductVersion "${APP_VERSION}.0"
VIAddVersionKey /LANG=${LANG_HEBREW} "ProductName" "${APP_NAME}"
VIAddVersionKey /LANG=${LANG_HEBREW} "FileDescription" "${APP_NAME}"
VIAddVersionKey /LANG=${LANG_HEBREW} "FileVersion" "${APP_VERSION}"
VIAddVersionKey /LANG=${LANG_HEBREW} "ProductVersion" "${APP_VERSION}"
VIAddVersionKey /LANG=${LANG_HEBREW} "CompanyName" "מיכאלוש"
VIAddVersionKey /LANG=${LANG_HEBREW} "LegalCopyright" "GPL-3.0"

; ---------------------------------------------------------------- משותף

!macro Log text
  Push "${text}"
  !ifdef __UNINSTALL__
    Call un.WriteLog
  !else
    Call WriteLog
  !endif
!macroend
!define Log "!insertmacro Log"

; אותן פונקציות למתקין ולמסיר (NSIS דורש עותק עם "un.").
!macro SharedFunctions un
  Function ${un}WriteLog
    Exch $0
    Push $1
    ClearErrors
    FileOpen $1 "${LOG_FILE}" a
    ${IfNot} ${Errors}
      FileSeek $1 0 END
      FileWriteUTF16LE $1 "$0${NL}"
      FileClose $1
    ${EndIf}
    DetailPrint "$0"
    Pop $1
    Pop $0
  FunctionEnd

  ; רק של המשתמש הזה: מתקין שרץ כמנהל היה סוגר גם שירות של משתמש אחר.
  ; TerminateProcess אסינכרוני, ו-taskkill מחמיץ תהליך שרק עולה (התקנה מיד
  ; אחרי התקנה): חוזרים עליו עד שקובץ ההרצה משתחרר, עד כעשר שניות.
  Function ${un}StopHelper
    ReadEnvStr $0 "USERNAME"
    StrCpy $1 0
    ${Do}
      nsExec::Exec '"$SYSDIR\taskkill.exe" /F /FI "USERNAME eq $0" /IM ${HELPER}'
      Pop $2
      Sleep 500
      ${IfNot} ${FileExists} "$INSTDIR\bin\${HELPER}"
        ${ExitDo}
      ${EndIf}
      ClearErrors
      Delete "$INSTDIR\bin\${HELPER}"
      ${IfNot} ${Errors}
        ${ExitDo}
      ${EndIf}
      IntOp $1 $1 + 1
      ${If} $1 >= 20
        ${Log} "The running service could not be stopped"
        ${ExitDo}
      ${EndIf}
    ${Loop}
  FunctionEnd
!macroend

!insertmacro SharedFunctions ""
!insertmacro SharedFunctions "un."

; איתור אוצריא והתוסף שבה: המסיר צריך אותם תמיד, והמתקין רק כשהוא מציע את
; התוסף (ב"שירות בלבד" הם היו פונקציות שלא נקראות).
!macro DetectionFunctions un
  ; מחסנית: מחרוזת, ואז מה מחפשים. מחזיר את המשך המחרוזת מהמופע, או "".
  Function ${un}FindText
    Exch $1 ; מה מחפשים
    Exch
    Exch $0 ; איפה
    Push $2
    Push $3
    StrLen $2 $1
    ${Do}
      ${If} $0 == ""
        ${ExitDo}
      ${EndIf}
      StrCpy $3 $0 $2
      ${If} $3 == $1
        ${ExitDo}
      ${EndIf}
      StrCpy $0 $0 "" 1
    ${Loop}
    Pop $3
    Pop $2
    Exch
    Pop $1
    Exch $0
  FunctionEnd

  ; `"C:\...\otzaria.exe" "%1"`: הנתיב שבפקודה, עם או בלי מרכאות.
  Function ${un}CommandExe
    Exch $0
    Push $1
    Push $2
    StrCpy $1 $0 1
    ${If} $1 == '"'
      StrCpy $0 $0 "" 1
      Push $0
      Push '"'
      Call ${un}FindText
      Pop $1
    ${Else}
      Push $0
      Push ".exe"
      Call ${un}FindText
      Pop $1
      ${If} $1 != ""
        StrCpy $1 $1 "" 4
      ${EndIf}
    ${EndIf}
    ; $1 הוא מה שאחרי הנתיב.
    StrLen $2 $1
    ${If} $2 > 0
      StrLen $1 $0
      IntOp $1 $1 - $2
      StrCpy $0 $0 $1
    ${EndIf}
    Pop $2
    Pop $1
    Exch $0
  FunctionEnd

  Function ${un}TryLocation
    Exch $0
    ${If} $0 != ""
    ${AndIf} $OtzariaExe == ""
      Push $1
      StrCpy $1 $0 1 -1
      ${If} $1 == "\"
        StrCpy $0 $0 -1
      ${EndIf}
      Pop $1
      ${If} ${FileExists} "$0\otzaria.exe"
        StrCpy $OtzariaExe "$0\otzaria.exe"
      ${EndIf}
    ${EndIf}
    Pop $0
  FunctionEnd

  Function ${un}TryCommand
    Exch $0
    ${If} $0 != ""
    ${AndIf} $OtzariaExe == ""
      Push $0
      Call ${un}CommandExe
      Pop $0
      ${If} ${FileExists} "$0"
        StrCpy $OtzariaExe $0
      ${EndIf}
    ${EndIf}
    Pop $0
  FunctionEnd

  ; קודם ההתקנה הרשומה של אוצריא ומיקומי ברירת המחדל, ורק אחר כך מטפל
  ; הפרוטוקול: אצל מפתחים הוא מצביע לפעמים על בנייה מקומית.
  Function ${un}FindOtzaria
    StrCpy $OtzariaExe ""
    SetRegView 64
    ReadRegStr $0 HKLM "${OTZARIA_KEY}" "InstallLocation"
    SetRegView 32
    Push $0
    Call ${un}TryLocation
    ReadRegStr $0 HKCU "${OTZARIA_KEY}" "InstallLocation"
    Push $0
    Call ${un}TryLocation
    ReadRegStr $0 HKLM "${OTZARIA_KEY}" "InstallLocation"
    Push $0
    Call ${un}TryLocation
    Push "$PROGRAMFILES64\Otzaria"
    Call ${un}TryLocation
    Push "$PROGRAMFILES32\Otzaria"
    Call ${un}TryLocation
    Push "$LOCALAPPDATA\Programs\Otzaria"
    Call ${un}TryLocation
    SetRegView 64
    ReadRegStr $0 HKLM "Software\Classes\otzaria\shell\open\command" ""
    SetRegView 32
    Push $0
    Call ${un}TryCommand
    ReadRegStr $0 HKCU "Software\Classes\otzaria\shell\open\command" ""
    Push $0
    Call ${un}TryCommand
  FunctionEnd

  ; "version" שבמניפסט. "minAppVersion" אינו תואם: המרכאות הן חלק מהחיפוש.
  Function ${un}ManifestVersion
    Exch $0
    Push $1
    Push $2
    Push $3
    Push $4
    StrCpy $4 ""
    ClearErrors
    FileOpen $1 $0 r
    ${IfNot} ${Errors}
      ${Do}
        ClearErrors
        FileRead $1 $2
        ${If} ${Errors}
          ${ExitDo}
        ${EndIf}
        Push $2
        Push '"version"'
        Call ${un}FindText
        Pop $3
        ${If} $3 != ""
          StrCpy $3 $3 "" 9
          Push $3
          Push '"'
          Call ${un}FindText
          Pop $3
          StrCpy $3 $3 "" 1
          Push $3
          Push '"'
          Call ${un}FindText
          Pop $2
          StrLen $2 $2
          StrLen $0 $3
          IntOp $0 $0 - $2
          StrCpy $4 $3 $0
          ${ExitDo}
        ${EndIf}
      ${Loop}
      FileClose $1
    ${EndIf}
    StrCpy $0 $4
    Pop $4
    Pop $3
    Pop $2
    Pop $1
    Exch $0
  FunctionEnd

  ; אוצריא שומרת כל גרסה בתיקייה משלה ולא מסמנת איזו פעילה; לכן "מעודכן" אם
  ; אחת מהן בגרסה הזו. תיקייה ריקה אחרי הסרה היא "לא מותקן". $PluginFound
  ; הוא מספר הגרסאות.
  Function ${un}CheckPlugin
    StrCpy $PluginFound 0
    StrCpy $PluginCurrent 0
    FindFirst $1 $2 "${PLUGIN_ROOT}\*"
    ${DoWhile} $2 != ""
      ${If} $2 != "."
      ${AndIf} $2 != ".."
        Push $1
        Push $2
        Push "${PLUGIN_ROOT}\$2\manifest.json"
        Call ${un}ManifestVersion
        Pop $3
        Pop $2
        Pop $1
        ${If} $3 != ""
          IntOp $PluginFound $PluginFound + 1
        ${EndIf}
        ${If} $3 == "${APP_VERSION}"
          StrCpy $PluginCurrent 1
        ${EndIf}
      ${EndIf}
      FindNext $1 $2
    ${Loop}
    FindClose $1
  FunctionEnd
!macroend

!insertmacro DetectionFunctions "un."
!ifndef LITE
  !insertmacro DetectionFunctions ""
!endif

; פתיחה בהרשאות הרגילות של המשתמש: מתקין שהורץ כמנהל היה מעביר את ההרשאה
; לשירות, ומשם לבר אילן שהשירות מפעיל. דרך explorer התהליך עולה כרגיל.
!macro IsElevated out
  UserInfo::GetAccountType
  Pop ${out}
!macroend

; ---------------------------------------------------------------- התקנה

Function .onInit
  ${IfNot} ${RunningX64}
    MessageBox MB_OK|MB_ICONSTOP|${MB_HE} "השירות דורש Windows של 64 סיביות." /SD IDOK
    Abort
  ${EndIf}
FunctionEnd

; מתקין שהורץ כמנהל מחשבון רגיל רץ כחשבון המנהל, ומתקין את השירות אצלו.
; השירות עצמו משווה את המשתמש שלו לבעלים של שולחן העבודה (קוד 20 = אחר);
; כשאי אפשר לדעת, ממשיכים.
Function WelcomeLeave
  InitPluginsDir
  File "/oname=$PLUGINSDIR\${HELPER}" "staging\bin\${HELPER}"
  ClearErrors
  ExecWait '"$PLUGINSDIR\${HELPER}" --check-install-user' $0
  ${IfNot} ${Errors}
  ${AndIf} $0 = 20
    MessageBox MB_YESNO|MB_ICONEXCLAMATION|MB_DEFBUTTON2|${MB_HE} "ההתקנה רצה כמשתמש אחר מזה שמחובר עכשיו בשולחן העבודה (כנראה בלחיצה על $\"הפעל כמנהל$\" מחשבון רגיל, ואז Windows מבקשת סיסמה של מנהל).${NL}${NL}השירות יותקן ויופעל רק עבור המשתמש שהמתקין רץ בשמו, ולא יעבוד אצל המשתמש המחובר: בהתחלה הוא נראה פועל, ואחרי התנתקות או הפעלה מחדש הוא נעלם.${NL}${NL}מומלץ לסגור את ההתקנה ולהפעיל אותה שוב בלחיצה כפולה רגילה, בלי $\"הפעל כמנהל$\" ובלי $\"הפעל כמשתמש אחר$\". לא נדרשות הרשאות מנהל.${NL}${NL}להמשיך בכל זאת?" /SD IDYES IDYES continue
    Abort
    continue:
  ${EndIf}
FunctionEnd

; התקנת Inno של גרסה קודמת: מוסרת בהסרה "לצורך עדכון" (ברירת המחדל של הסרה
; שקטה), שמשאירה את הנתונים. אחרת היו נשארות שתי רשומות ב"אפליקציות".
Function RemoveInnoInstall
  ReadRegStr $0 HKCU "${INNO_KEY}" "UninstallString"
  ${If} $0 == ""
    Return
  ${EndIf}
  ${Log} "Removing the previous (Inno Setup) installation: $0"
  ClearErrors
  ExecWait '$0 /VERYSILENT /SUPPRESSMSGBOXES /NORESTART' $1
  StrCpy $2 0
  ${Do}
    ReadRegStr $0 HKCU "${INNO_KEY}" "UninstallString"
    ${If} $0 == ""
      ${ExitDo}
    ${EndIf}
    Sleep 200
    IntOp $2 $2 + 1
  ${LoopUntil} $2 >= 100
  ${Log} "Previous uninstaller finished with code $1"
  DeleteRegKey HKCU "${INNO_KEY}"
  Delete "$INSTDIR\unins000.exe"
  Delete "$INSTDIR\unins000.dat"
FunctionEnd

; טקסט מסך הסיום לפי מצב התוסף באוצריא. אוצריא מציעה את שתי ההרשאות כבויות,
; ובלעדיהן אין תפריט, קיצורים ועבודה ברקע. השטח במסך קבוע (כשבע שורות):
; טקסט ארוך יותר נחתך.
Function PrepareFinish
  StrCpy $ShowRun 0
  StrCpy $RunText ""
!ifdef LITE
  StrCpy $FinishText "השירות פועל.${NL}${NL}אם התוסף $\"בר אילן$\" עוד לא מותקן באוצריא, התקינו אותו מחנות התוספים של אוצריא. אם הוא כבר מותקן, הוא יעבוד עם השירות מעצמו."
!else
  Call FindOtzaria
  Call CheckPlugin
  ${Log} "Otzaria: $OtzariaExe; installed plugin versions: $PluginFound; current: $PluginCurrent"
  ${If} $OtzariaExe == ""
    StrCpy $FinishText "לא נמצאה אוצריא במחשב, ולכן התוסף לא הותקן. אחרי שתתקינו אותה, הריצו שוב את המתקין הזה, או התקינו את התוסף מחנות התוספים שבאוצריא."
    ${Log} "Plugin offer: none (Otzaria not found)"
    Return
  ${EndIf}
  ${If} $PluginCurrent == 1
    StrCpy $FinishText "התוסף באוצריא כבר מעודכן (גרסה ${APP_VERSION}), ונמצא בכלים ← תוספים ← $\"בר אילן$\".${NL}${NL}אם עוד לא הדלקתם את $\"הוספת רכיבים לתוכנה$\": הגדרות אוצריא ← כלים ← $\"בר אילן$\" ← $\"ניהול הרשאות$\"."
    ${Log} "Plugin offer: none (already current)"
    Return
  ${EndIf}
  ; רק major.minor.patch: החלק הרביעי של גרסת הקובץ הוא מספר בנייה. גרסה
  ; שאינה נקראת (בנייה מקומית) אינה "ישנה".
  ClearErrors
  GetDLLVersion "$OtzariaExe" $0 $1
  ${IfNot} ${Errors}
    IntOp $2 $0 / 0x10000
    IntOp $3 $0 & 0xFFFF
    IntOp $4 $1 / 0x10000
    ${VersionCompare} "$2.$3.$4" "${MIN_APP_VERSION3}" $5
    ${If} $5 == 2
      StrCpy $FinishText "התוסף בגרסה ${APP_VERSION} דורש אוצריא ${MIN_APP_VERSION3} ומעלה. אחרי שתעדכנו אותה, הריצו שוב את המתקין הזה, או התקינו את התוסף מחנות התוספים שבאוצריא."
      ${Log} "Plugin offer: none (Otzaria $2.$3.$4 is too old)"
      Return
    ${EndIf}
  ${EndIf}
  StrCpy $ShowRun 1
  ${If} $PluginFound > 0
    StrCpy $RunText "לעדכן את התוסף באוצריא לגרסה ${APP_VERSION} (מומלץ)"
    StrCpy $FinishText "אוצריא תיפתח ותציע לעדכן את התוסף. ההרשאות שהדלקתם נשמרות.${NL}${NL}אם עוד לא הדלקתם את $\"הוספת רכיבים לתוכנה$\": הגדרות אוצריא ← כלים ← $\"בר אילן$\" ← $\"ניהול הרשאות$\"."
    ${Log} "Plugin offer: update"
  ${Else}
    StrCpy $RunText "להתקין את התוסף באוצריא (מומלץ)"
    StrCpy $FinishText "אוצריא תיפתח ותציע להתקין את התוסף. בחלון שלה הדליקו את $\"הוספת רכיבים לתוכנה$\" ולחצו $\"התקן$\".${NL}${NL}התוסף נמצא בכלים ← תוספים ← $\"בר אילן$\"."
    ${Log} "Plugin offer: install"
  ${EndIf}
!endif
FunctionEnd

Section
  ${Log} "Installing ${APP_NAME} ${APP_VERSION}"
  Call StopHelper
  Call RemoveInnoInstall

  ClearErrors
  SetOutPath "$INSTDIR\bin"
  File "staging\bin\${HELPER}"
  SetOutPath "$INSTDIR\lib"
  File "staging\lib\sqlite3.dll"
  SetOutPath "$INSTDIR"
  File "icon.ico"
!ifdef LITE
  ; קובץ תוסף ממתקין מלא קודם היה נשאר ישן ליד השירות החדש.
  Delete "$INSTDIR\${PLUGIN_FILE}"
  ClearErrors
!else
  File "staging\${PLUGIN_FILE}"
!endif
  WriteUninstaller "$INSTDIR\uninstall.exe"
  ${If} ${Errors}
    ${Log} "Installation failed: some files could not be written"
    SetErrorLevel 2
    Abort "לא הצלחנו לכתוב את קובצי השירות."
  ${EndIf}

  ; הפעלה בכל כניסה למשתמש. המרכאות נדרשות בגלל רווחים אפשריים בנתיב.
  WriteRegStr HKCU "${RUN_KEY}" "${RUN_VALUE}" '"$INSTDIR\bin\${HELPER}" --logon'
  ; "אפליקציות הפעלה" של Windows זוכרת השבתה בנפרד מערך ההפעלה, והיא שורדת
  ; עדכון: אחרי התקנה חדשה ההפעלה האוטומטית חוזרת להיות פעילה.
  DeleteRegValue HKCU "${APPROVED_KEY}" "${RUN_VALUE}"

  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayName" "${APP_NAME}"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayVersion" "${APP_VERSION}"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "Publisher" "מיכאלוש"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayIcon" "$INSTDIR\icon.ico"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "UninstallString" '"$INSTDIR\uninstall.exe"'
  WriteRegStr HKCU "${UNINSTALL_KEY}" "QuietUninstallString" '"$INSTDIR\uninstall.exe" /S'
  WriteRegStr HKCU "${UNINSTALL_KEY}" "URLInfoAbout" "https://github.com/mmichaelush/otzaria-responsa-plugin"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "HelpLink" "https://github.com/mmichaelush/otzaria-responsa-plugin/blob/main/docs/USER_GUIDE.md"
  WriteRegDWORD HKCU "${UNINSTALL_KEY}" "NoModify" 1
  WriteRegDWORD HKCU "${UNINSTALL_KEY}" "NoRepair" 1
  ${GetSize} "$INSTDIR" "/S=0K" $0 $1 $2
  IntFmt $0 "0x%08X" $0
  WriteRegDWORD HKCU "${UNINSTALL_KEY}" "EstimatedSize" "$0"

  ; הפעלה ידנית של השירות בלי להריץ את ההתקנה מחדש.
  CreateShortcut "${SHORTCUT}" "$INSTDIR\bin\${HELPER}" "" "$INSTDIR\icon.ico" 0 SW_SHOWNORMAL "" "מפעיל את השירות שמחבר את אוצריא לבר אילן"

  ; מפעילים מיד, כדי שלא יהיה צורך להתנתק ולהתחבר.
  !insertmacro IsElevated $0
  ${If} $0 == "Admin"
    Exec '"$WINDIR\explorer.exe" "$INSTDIR\bin\${HELPER}"'
  ${Else}
    Exec '"$INSTDIR\bin\${HELPER}"'
  ${EndIf}

  Call PrepareFinish
SectionEnd

!ifndef LITE
Function FinishShow
  ${If} $ShowRun != 1
    ${NSD_Uncheck} $mui.FinishPage.Run
    ShowWindow $mui.FinishPage.Run ${SW_HIDE}
  ${EndIf}
FunctionEnd

; קובץ התוסף שחולץ לתיקיית ההתקנה: אוצריא מקבלת אותו כארגומנט, ומעבירה אותו
; למסלול otzaria://plugin/install-local שלה (אין כאן הורדה של שום דבר).
Function InstallPlugin
  ${If} $ShowRun != 1
    Return
  ${EndIf}
  !insertmacro IsElevated $0
  ${If} $0 == "Admin"
    Exec '"$WINDIR\explorer.exe" "$INSTDIR\${PLUGIN_FILE}"'
  ${Else}
    Exec '"$OtzariaExe" "$INSTDIR\${PLUGIN_FILE}"'
  ${EndIf}
FunctionEnd
!endif

; ---------------------------------------------------------------- הסרה
; 1 (עדכון): השירות בלבד. 2 (רגילה): גם תיקיית הנתונים. 3 (מלאה): גם התוסף
; באוצריא. בכל אחת תיקיית ההתקנה, ערך ההפעלה והקיצור מוסרים.

Function un.onInit
  StrCpy $Mode 0
  ${GetParameters} $0
  ClearErrors
  ${GetOptions} $0 "/MODE=" $1
  ${IfNot} ${Errors}
    ${If} $1 == "update"
    ${OrIf} $1 == "1"
      StrCpy $Mode 1
    ${ElseIf} $1 == "regular"
    ${OrIf} $1 == "2"
      StrCpy $Mode 2
    ${ElseIf} $1 == "full"
    ${OrIf} $1 == "3"
      StrCpy $Mode 3
    ${EndIf}
  ${EndIf}
  ${If} $Mode == 0
  ${AndIf} ${Silent}
    StrCpy $Mode 1
  ${EndIf}
FunctionEnd

Function un.ModePage
  ${If} $Mode != 0
    Abort ; נבחר בשורת הפקודה: בלי דף.
  ${EndIf}
  !insertmacro MUI_HEADER_TEXT "מה להסיר?" "${APP_NAME}"
  nsDialogs::SetRTL $(^RTL)
  nsDialogs::Create 1018
  Pop $0
  ${If} $0 == error
    Abort
  ${EndIf}

  ${NSD_CreateRadioButton} 0 0 100% 11u "הסרה לצורך עדכון או התקנה מחדש"
  Pop $RadioUpdate
  ${NSD_CreateLabel} 0 13u 100% 20u "מסיר רק את השירות. רשימת הספרים נשמרת, ואין צורך לקרוא אותה שוב אחרי ההתקנה."
  Pop $1
  ${NSD_CreateRadioButton} 0 40u 100% 11u "הסרה רגילה (מומלץ)"
  Pop $RadioRegular
  ${NSD_CreateLabel} 0 53u 100% 20u "מסיר גם את רשימת הספרים ואת קובצי היומן. התוסף וההגדרות שלו נשארים באוצריא."
  Pop $1
  ${NSD_CreateRadioButton} 0 80u 100% 11u "הסרה מלאה"
  Pop $RadioFull
  ${NSD_CreateLabel} 0 93u 100% 20u "מסיר הכול, כולל את התוסף מאוצריא ואת ההגדרות שלו."
  Pop $1
  ${NSD_Check} $RadioRegular

  GetDlgItem $0 $HWNDPARENT 1
  SendMessage $0 ${WM_SETTEXT} 0 "STR:הסרה"
  nsDialogs::Show
FunctionEnd

Function un.ModePageLeave
  ${NSD_GetState} $RadioUpdate $0
  ${NSD_GetState} $RadioFull $1
  ${If} $0 == ${BST_CHECKED}
    StrCpy $Mode 1
  ${ElseIf} $1 == ${BST_CHECKED}
    StrCpy $Mode 3
  ${Else}
    StrCpy $Mode 2
  ${EndIf}
FunctionEnd

; אחרי הסרה נשארת תיקייה ריקה בשם ה-id. רק תיקיות ריקות: תיקייה עם קבצים
; אולי עדיין רשומה באוצריא.
Function un.RemoveEmptyDirs
  Exch $0
  Push $1
  Push $2
  FindFirst $1 $2 "$0\*"
  ${DoWhile} $2 != ""
    ${If} $2 != "."
    ${AndIf} $2 != ".."
    ${AndIf} ${FileExists} "$0\$2\*.*"
      Push "$0\$2"
      Call un.RemoveEmptyDirs
    ${EndIf}
    FindNext $1 $2
  ${Loop}
  FindClose $1
  RMDir "$0"
  Pop $2
  Pop $1
  Pop $0
FunctionEnd

; מסך ההגדרות ← כלים של אוצריא, והמתנה שהמשתמש ימחק שם. רק כשהשירות לא מצא
; איפה התוסף רשום או נכשל. $R9 = מספר הגרסאות לפני ההסרה.
Function un.RemovePluginInOtzaria
  StrCpy $PluginKept 1
  ${If} ${Silent}
  ${OrIf} $OtzariaExe == ""
    ${Log} "Plugin kept: silent uninstall or Otzaria not found."
    Return
  ${EndIf}
  !insertmacro IsElevated $0
  ${If} $0 == "Admin"
    Exec '"$WINDIR\explorer.exe" "otzaria://open/sdk"'
  ${Else}
    Exec '"$OtzariaExe" "otzaria://open/sdk"'
  ${EndIf}
  MessageBox MB_OKCANCEL|MB_ICONINFORMATION|${MB_HE} "אוצריא נפתחת עכשיו בהגדרות ← כלים. התוסף מוסר באוצריא עצמה, כדי שלא יישארו בה רישומים שלו.${NL}${NL}1. ברשימת התוספים סמנו את $\"בר אילן$\".${NL}2. לחצו $\"מחק$\" ואשרו.${NL}3. חזרו לחלון הזה ולחצו $\"אישור$\".${NL}${NL}$\"ביטול$\" ממשיך בהסרה ומשאיר את התוסף באוצריא." IDOK check
  ${Log} "Plugin kept: user skipped."
  Return
  check:
    ; אוצריא מוחקת את התיקייה אסינכרונית, ולכן ממתינים מעט.
    StrCpy $R8 0
    ${Do}
      Call un.CheckPlugin
      ${If} $PluginFound < $R9
        RMDir /r "${PLUGIN_ROOT}"
        StrCpy $PluginRemoved 1
        StrCpy $PluginKept 0
        ${Log} "Plugin removed in Otzaria."
        Return
      ${EndIf}
      Sleep 200
      IntOp $R8 $R8 + 1
    ${LoopUntil} $R8 >= 10
    MessageBox MB_OKCANCEL|MB_ICONEXCLAMATION|${MB_HE} "התוסף עדיין מותקן באוצריא.${NL}${NL}בהגדרות ← כלים סמנו את $\"בר אילן$\", לחצו $\"מחק$\" ואשרו, ואז לחצו כאן $\"אישור$\".${NL}${NL}$\"ביטול$\" ממשיך בהסרה ומשאיר את התוסף באוצריא." IDOK check
    ${Log} "Plugin kept: still installed after the user gave up."
FunctionEnd

; לאוצריא אין פקודה חיצונית להסרת תוסף, ולכן השירות עושה מה ש"מחק" שבה עושה
; (OtzariaPluginRemover), ורק כשאוצריא סגורה. קודי היציאה: 0 הוסר, 10 לא
; מותקן, 11 אוצריא פתוחה.
Function un.RemovePlugin
  Call un.CheckPlugin
  StrCpy $R9 $PluginFound
  Call un.FindOtzaria
  ${IfNot} ${FileExists} "$INSTDIR\bin\${HELPER}"
    ${Log} "Plugin removal: the service executable is missing."
    ${If} $R9 > 0
      Call un.RemovePluginInOtzaria
    ${EndIf}
    Return
  ${EndIf}
  StrCpy $R7 '"$INSTDIR\bin\${HELPER}" --remove-otzaria-plugin=${PLUGIN_ID}'
  ${If} $OtzariaExe != ""
    StrCpy $R7 '$R7 "--otzaria=$OtzariaExe"'
  ${EndIf}
  retry:
    ClearErrors
    ExecWait '$R7' $R6
    ${If} ${Errors}
      StrCpy $R6 -1
    ${EndIf}
    ${Log} "Plugin removal: exit code $R6"
    ${If} $R6 == 0
      Push "${PLUGIN_ROOT}"
      Call un.RemoveEmptyDirs
      StrCpy $PluginRemoved 1
    ${ElseIf} $R6 == 10
      Push "${PLUGIN_ROOT}"
      Call un.RemoveEmptyDirs
      ${Log} "Plugin is not installed in Otzaria."
    ${ElseIf} $R6 == 11
      StrCpy $PluginKept 1
      ${If} ${Silent}
        ${Log} "Plugin kept: Otzaria is open (silent uninstall)."
        Return
      ${EndIf}
      MessageBox MB_OKCANCEL|MB_ICONINFORMATION|${MB_HE} "כדי להסיר את התוסף, אוצריא צריכה להיות סגורה: היא שומרת את רשימת התוספים בזמן שהיא פתוחה.${NL}${NL}סגרו את אוצריא (את כל החלונות שלה) ולחצו $\"אישור$\".${NL}${NL}$\"ביטול$\" ממשיך בהסרה ומשאיר את התוסף באוצריא." IDOK retry
      ${Log} "Plugin kept: Otzaria stayed open."
    ${Else}
      Call un.RemovePluginInOtzaria
    ${EndIf}
FunctionEnd

Function un.RemoveData
  StrCpy $1 0
  ${Do}
    ${IfNot} ${FileExists} "${DATA_DIR}\*.*"
      ${ExitDo}
    ${EndIf}
    RMDir /r "${DATA_DIR}"
    Sleep 300
    IntOp $1 $1 + 1
  ${LoopUntil} $1 >= 5
  ${If} ${FileExists} "${DATA_DIR}\*.*"
    StrCpy $DataLeft 1
  ${Else}
    StrCpy $DataRemoved 1
  ${EndIf}
  ${Log} "Data dir removed: $DataRemoved"
FunctionEnd

Function un.ShowSummary
  Call un.CheckPlugin
  StrCpy $0 "${NL}• השירות שרץ ברקע, וההפעלה שלו בכניסה ל-Windows."
  StrCpy $1 ""
  ${If} $DataRemoved == 1
    StrCpy $0 "$0${NL}• רשימת הספרים, קובצי היומן ושאר הנתונים של השירות."
  ${ElseIf} $Mode == 1
  ${AndIf} ${FileExists} "${DATA_DIR}\*.*"
    StrCpy $1 "$1${NL}• רשימת הספרים, לשימוש בהתקנה הבאה (${DATA_DIR})."
  ${EndIf}
  ${If} $PluginRemoved == 1
    StrCpy $0 "$0${NL}• התוסף באוצריא וההגדרות שלו."
  ${ElseIf} $PluginKept == 1
  ${OrIf} $PluginFound > 0
    StrCpy $1 "$1${NL}• התוסף באוצריא. בלי השירות הוא יציג $\"צריך להתקין רכיב קטן$\". כדי להסיר אותו: הגדרות אוצריא ← כלים, סמנו את $\"בר אילן$\" ולחצו $\"מחק$\"."
  ${EndIf}
  StrCpy $2 "הוסרו:$0"
  ${If} $1 != ""
    StrCpy $2 "$2${NL}${NL}נשארו:$1"
  ${EndIf}
  ${If} $DataLeft == 1
    StrCpy $2 "$2${NL}${NL}חלק מהקבצים לא נמחקו, כנראה כי תוכנה אחרת פותחת אותם. אפשר למחוק את התיקייה ידנית: ${DATA_DIR}"
  ${EndIf}
  ${Log} "$2"
  MessageBox MB_OK|MB_ICONINFORMATION|${MB_HE} "$2" /SD IDOK
FunctionEnd

Section "Uninstall"
  ${Log} "Uninstalling ${APP_NAME} ${APP_VERSION}, mode $Mode"
  StrCpy $PluginRemoved 0
  StrCpy $PluginKept 0
  StrCpy $DataRemoved 0
  StrCpy $DataLeft 0
  ${If} $Mode == 3
    Call un.RemovePlugin
  ${EndIf}
  Call un.StopHelper
  Delete "$INSTDIR\lib\sqlite3.dll"
  Delete "$INSTDIR\icon.ico"
  Delete "$INSTDIR\${PLUGIN_FILE}"
  Delete "$INSTDIR\uninstall.exe"
  RMDir "$INSTDIR\bin"
  RMDir "$INSTDIR\lib"
  ; גם מה שלא הותקן מכאן, אבל רק בתיקייה הקבועה שלנו: עותק של המסיר שהורץ
  ; מתיקייה אחרת לא ימחק אותה.
  ${If} $INSTDIR == "${APP_DIR}"
    RMDir /r "$INSTDIR"
  ${Else}
    RMDir "$INSTDIR"
  ${EndIf}
  DeleteRegValue HKCU "${RUN_KEY}" "${RUN_VALUE}"
  DeleteRegValue HKCU "${APPROVED_KEY}" "${RUN_VALUE}"
  DeleteRegKey HKCU "${UNINSTALL_KEY}"
  Delete "${SHORTCUT}"
  ${If} $Mode >= 2
    Call un.RemoveData
  ${EndIf}
  Call un.ShowSummary
SectionEnd
