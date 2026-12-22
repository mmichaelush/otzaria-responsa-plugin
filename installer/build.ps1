<#
  בונה את המתקין: השירות, קובץ התוסף, ואז NSIS.

    pwsh installer/build.ps1              # הכול
    pwsh installer/build.ps1 -SkipHelper  # רק אריזה מחדש, עם השירות שכבר נבנה

  הקובץ שמור ב-UTF-8 עם BOM: בלעדיו PowerShell 5.1 קורא אותו כ-ANSI והעברית נשברת.

  דרישות: Dart SDK, Node.js, Python, NSIS 3 (makensis.exe), ועותק של
  Otzaria/otzaria-plugin-validator (נמשך אוטומטית ל-build/validator).
#>
param(
  [switch]$SkipHelper
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$installer = $PSScriptRoot
$staging = Join-Path $installer 'staging'
$buildDir = Join-Path $root 'build'
$manifest = Get-Content (Join-Path $root 'plugin/manifest.json') -Raw | ConvertFrom-Json
$version = $manifest.version

function Step($text) { Write-Host "== $text" -ForegroundColor Cyan }

# גרסת השירות חייבת להתאים לגרסת התוסף: השירות מדווח אותה ב-/health.
$serviceVersion = Select-String -Path (Join-Path $root 'helper/lib/src/server/helper_service.dart') `
  -Pattern "serverVersion = '([^']+)'" | ForEach-Object { $_.Matches[0].Groups[1].Value }
if ($serviceVersion -ne $version) {
  throw "גרסת השירות ($serviceVersion) שונה מגרסת התוסף ($version)."
}
# ב-CI, תג v0.2.0 על מניפסט 0.1.0 היה מפרסם גרסה בשם אחד וקובץ של אחרת.
if ($env:GITHUB_REF_TYPE -eq 'tag' -and $env:GITHUB_REF_NAME -ne "v$version") {
  throw "התג $env:GITHUB_REF_NAME אינו תואם לגרסה $version שבמניפסט."
}

if (-not $SkipHelper) {
  Step 'בניית השירות'
  Push-Location (Join-Path $root 'helper')
  try {
    # רק מה שנעול ב-pubspec.lock: בנייה של גרסה צריכה להיות ניתנת לשחזור.
    dart pub get --enforce-lockfile | Out-Null
    if ($LASTEXITCODE -ne 0) { throw 'dart pub get נכשל' }
    dart build cli
    if ($LASTEXITCODE -ne 0) { throw 'dart build cli נכשל' }
  } finally { Pop-Location }
}

Step 'הכנת staging'
if (Test-Path $staging) { Remove-Item $staging -Recurse -Force }
New-Item -ItemType Directory -Path $staging | Out-Null
Copy-Item -Recurse (Join-Path $root 'helper/build/cli/windows_x64/bundle/*') $staging
$python = if (Get-Command py -ErrorAction SilentlyContinue) { 'py' } else { 'python' }
& $python -X utf8 (Join-Path $root 'tools/set_gui_subsystem.py') (Join-Path $staging 'bin/responsa_helper.exe')
if ($LASTEXITCODE -ne 0) { throw 'סימון השירות כתוכנת GUI נכשל' }

Step 'אריזת התוסף ובדיקתו בוולידטור הרשמי'
$validator = Join-Path $buildDir 'validator'
# commit קבוע ולא תג זז: הוולידטור אורז את קובץ התוסף שנכנס למתקין.
$validatorCommit = 'c19e85b5e823b85449cc3e064c14449a28cb2811' # v1.20.1
$have = if (Test-Path (Join-Path $validator '.git')) { git -C $validator rev-parse HEAD } else { '' }
if ($have -ne $validatorCommit) {
  if (Test-Path $validator) { Remove-Item $validator -Recurse -Force }
  git init --quiet $validator
  git -C $validator fetch --quiet --depth 1 https://github.com/Otzaria/otzaria-plugin-validator $validatorCommit
  if ($LASTEXITCODE -ne 0) { throw 'הורדת הוולידטור נכשלה' }
  git -C $validator checkout --quiet FETCH_HEAD
  if ($LASTEXITCODE -ne 0) { throw 'הורדת הוולידטור נכשלה' }
}
$env:INPUT_BUILD = 'true'
# בלי GITHUB_OUTPUT הוולידטור כותב את הפלטים (total-warnings) ל-stdout, גם
# בתוך GitHub Actions; אחרת הבדיקה שלמטה הייתה מקבלת מספר ריק.
$githubOutput = $env:GITHUB_OUTPUT
$env:GITHUB_OUTPUT = $null
# ב-PowerShell 5.1, עם Stop, כל שורה ש-node כותב ל-stderr (גם אזהרה) הופכת
# לחריגה. קוד היציאה הוא מה שמכריע.
$ErrorActionPreference = 'Continue'
$output = node (Join-Path $validator 'src/cli.js') (Join-Path $root 'plugin') `
  --app-version $manifest.minAppVersion --publish false 2>&1 |
  ForEach-Object { "$_" }
$validatorExit = $LASTEXITCODE
$ErrorActionPreference = 'Stop'
$env:INPUT_BUILD = $null
$env:GITHUB_OUTPUT = $githubOutput
$output | Where-Object { $_ -notmatch '^OUTPUT ' } | Write-Host
if ($validatorExit -ne 0) { throw 'הוולידטור נכשל' }
# כמו ב-CI: מותרות רק ההמלצות להסיר הרשאת בסיס מוצהרת.
$warnings = ($output | Where-Object { $_ -match '^OUTPUT total-warnings=(\d+)' } | Select-Object -First 1) -replace '^OUTPUT total-warnings=', ''
node (Join-Path $root 'tools/validator-warnings.js') (Join-Path $root 'plugin/manifest.json') $warnings
if ($LASTEXITCODE -ne 0) { throw 'אזהרות בוולידטור' }
# לפי השם ולא לפי הפלט: ב-GitHub Actions הוולידטור כותב את הנתיב ל-
# $GITHUB_OUTPUT ולא ל-stdout.
$pluginFile = Join-Path $root "$($manifest.id)-$version.otzplugin"
if (-not (Test-Path $pluginFile)) { throw "קובץ התוסף לא נבנה: $pluginFile" }
Move-Item -Force $pluginFile (Join-Path $staging 'OtzariaResponsa.otzplugin')

Step 'NSIS'
$makensis = @(
  (Get-Command makensis -ErrorAction SilentlyContinue).Source,
  'C:/Program Files (x86)/NSIS/makensis.exe',
  'C:/Program Files/NSIS/makensis.exe'
) | Where-Object { $_ -and (Test-Path $_) } | Select-Object -First 1
if (-not $makensis) { throw 'makensis.exe לא נמצא. יש להתקין NSIS 3.' }
New-Item -ItemType Directory -Force -Path (Join-Path $installer 'output') | Out-Null
# minAppVersion בשלושה חלקים: המתקין משווה לגרסת הקובץ של otzaria.exe.
$minParts = @($manifest.minAppVersion.Split('.') + '0' + '0')[0..2] -join '.'
$defines = @("/DAPP_VERSION=$version", "/DPLUGIN_ID=$($manifest.id)", "/DMIN_APP_VERSION3=$minParts")
$script = Join-Path $installer 'OtzariaResponsa.nsi'
& $makensis /V2 /WX /INPUTCHARSET UTF8 @defines $script
if ($LASTEXITCODE -ne 0) { throw 'makensis נכשל' }

# "שירות בלבד": אותו שירות בלי קובץ התוסף, למי שהתוסף אצלו מהחנות.
& $makensis /V2 /WX /INPUTCHARSET UTF8 /DLITE @defines $script
if ($LASTEXITCODE -ne 0) { throw 'makensis (שירות בלבד) נכשל' }

$setup = Join-Path $installer "output/OtzariaResponsa-Setup-$version.exe"
$lite = Join-Path $installer "output/OtzariaResponsa-Service-$version.exe"
Step "מוכן: $setup"
Step "מוכן (שירות בלבד): $lite"
