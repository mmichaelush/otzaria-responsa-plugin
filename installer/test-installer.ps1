<#
  בדיקת שני המתקינים שנבנו ב-installer/output: מתקינים ומסירים באמת, ולכן
  רצה רק ב-GitHub Actions (מכונה חד-פעמית). במקום אוצריא שמים תוכנה ריקה עם
  מספר גרסה, ורואים ביומן ההתקנה מה המתקין היה מציע.
#>
$ErrorActionPreference = 'Stop'
if ($env:GITHUB_ACTIONS -ne 'true') { throw 'הבדיקה מתקינה ומסירה באמת, ורצה רק ב-GitHub Actions.' }

$root = Split-Path -Parent $PSScriptRoot
$manifest = Get-Content (Join-Path $root 'plugin/manifest.json') -Raw | ConvertFrom-Json
$version = $manifest.version
$full = Join-Path $PSScriptRoot "output/OtzariaResponsa-Setup-$version.exe"
$lite = Join-Path $PSScriptRoot "output/OtzariaResponsa-Service-$version.exe"
$plugin = Join-Path $PSScriptRoot 'staging/OtzariaResponsa.otzplugin'

$app = Join-Path $env:LOCALAPPDATA 'Programs\OtzariaResponsa'
$data = Join-Path $env:LOCALAPPDATA 'OtzariaResponsa'
$otzariaDir = Join-Path $env:LOCALAPPDATA 'Programs\Otzaria'
$installed = Join-Path $env:APPDATA "otzaria\plugins\installed\$($manifest.id)"
$log = Join-Path $env:TEMP 'OtzariaResponsa-Setup.log'
$uninstallKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\OtzariaResponsa'
$innoKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\{8C1E4D2A-5B7F-4E3A-9C61-2F0B7A9D4E15}_is1'
$runKey = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run'
$shortcut = Join-Path ([Environment]::GetFolderPath('Programs')) 'הפעלת שירות בר אילן לאוצריא.lnk'
$work = Join-Path $env:RUNNER_TEMP 'installer-test'
New-Item -ItemType Directory -Force -Path $work | Out-Null

$script:failures = 0
function Check($condition, $text) {
  if ($condition) { Write-Host "  ok   $text" }
  else { Write-Host "  FAIL $text" -ForegroundColor Red; $script:failures++ }
}
function Step($text) { Write-Host "== $text" -ForegroundColor Cyan }

# WaitForExit ולא -Wait: Start-Process -Wait מחכה גם לשירות שהמתקין הפעיל.
function Invoke-Exe($path, [string[]]$arguments) {
  $process = Start-Process -FilePath $path -ArgumentList $arguments -PassThru
  if (-not $process.WaitForExit(180000)) { throw "$path לא הסתיים" }
  return $process.ExitCode
}
function Wait-Until([scriptblock]$condition, $seconds = 30) {
  $end = (Get-Date).AddSeconds($seconds)
  while (-not (& $condition)) {
    if ((Get-Date) -gt $end) { return $false }
    Start-Sleep -Milliseconds 300
  }
  return $true
}
function Install($setup) {
  Remove-Item $log -ErrorAction SilentlyContinue
  $code = Invoke-Exe $setup @('/S')
  Check ($code -eq 0) "התקנה שקטה יצאה ב-0 (קוד $code)"
  if ($code -ne 0) { Get-Content $log -Encoding Unicode | Write-Host }
}
# המסיר מעתיק את עצמו ל-%TEMP% וחוזר מיד, ולכן ממתינים לרישום.
function Uninstall([string[]]$arguments) {
  Invoke-Exe (Join-Path $app 'uninstall.exe') $arguments | Out-Null
  Check (Wait-Until { -not (Test-Path $uninstallKey) -and -not (Get-Process responsa_helper -ErrorAction SilentlyContinue) }) "ההסרה ($arguments) הסתיימה"
}
function LogHas($pattern) { (Test-Path $log) -and ((Get-Content $log -Raw -Encoding Unicode) -match $pattern) }

function Build-Stub($name, $body) {
  $nsi = Join-Path $work "$name.nsi"
  $exe = Join-Path $work "$name.exe"
  "Unicode true`r`nOutFile `"$exe`"`r`nRequestExecutionLevel user`r`nSilentInstall silent`r`n$body" |
    Set-Content -Path $nsi -Encoding utf8BOM
  $makensis = (Get-Command makensis -ErrorAction SilentlyContinue).Source
  if (-not $makensis) { $makensis = 'C:/Program Files (x86)/NSIS/makensis.exe' }
  & $makensis /V2 $nsi | Out-Host
  if ($LASTEXITCODE -ne 0) { throw "בניית $name נכשלה" }
  return $exe
}
function Set-FakeOtzaria($fileVersion) {
  $stub = Build-Stub "otzaria-$fileVersion" "VIProductVersion `"$fileVersion.0`"`r`nVIAddVersionKey `"FileVersion`" `"$fileVersion`"`r`nSection`r`nSectionEnd`r`n"
  New-Item -ItemType Directory -Force -Path $otzariaDir | Out-Null
  Copy-Item -Force $stub (Join-Path $otzariaDir 'otzaria.exe')
}
function Set-FakePlugin($pluginVersion) {
  Remove-Item $installed -Recurse -Force -ErrorAction SilentlyContinue
  $dir = Join-Path $installed '.release-test'
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  "{`r`n  `"schemaVersion`": 1,`r`n  `"id`": `"$($manifest.id)`",`r`n  `"minAppVersion`": `"0.9.0`",`r`n  `"version`": `"$pluginVersion`"`r`n}" |
    Set-Content -Path (Join-Path $dir 'manifest.json') -Encoding utf8NoBOM
}

Step 'חילוץ סטטי ב-7-Zip, כמו בחנות'
$sevenZip = (Get-Command 7z).Source
$expected = (Get-FileHash $plugin -Algorithm SHA256).Hash
foreach ($setup in $full, $lite) {
  $out = Join-Path $work ([IO.Path]::GetFileNameWithoutExtension($setup))
  $listing = & $sevenZip l $setup | Out-String
  Check ($listing -match 'Type = Nsis') "$(Split-Path -Leaf $setup): 7-Zip מזהה מתקין NSIS"
  # החנות (extract.js) דוחה מתקין שלא לכל קובץ בו יש גודל ידוע מראש.
  $entries = ((& $sevenZip l -slt $setup) -join "`n") -split '(?m)^----------$' | Select-Object -Last 1
  $unsized = @($entries -split "`n`n" | Where-Object { $_ -match '(?m)^Path = ' -and $_ -notmatch '(?m)^Size = \d' -and $_ -notmatch '(?m)^Folder = \+' })
  Check ($unsized.Count -eq 0) "$(Split-Path -Leaf $setup): לכל קובץ במתקין יש גודל ידוע, כמו שהחנות דורשת"
  $unsized | ForEach-Object { Write-Host "  בלי גודל: $(($_ -split "`n" -match '^Path = ')[0])" }
  & $sevenZip x -y "-o$out" $setup | Out-Null
  $found = @(Get-ChildItem $out -Recurse -Filter '*.otzplugin')
  if ($setup -eq $full) {
    Check ($found.Count -eq 1 -and (Get-FileHash $found[0].FullName -Algorithm SHA256).Hash -eq $expected) 'קובץ התוסף שבמתקין זהה בית-בית לזה שפורסם'
    if ($found.Count) { Write-Host "  נתיב התוסף בתוך המתקין: $($found[0].FullName.Substring($out.Length + 1))" }
  } else {
    Check ($found.Count -eq 0) 'ב"שירות בלבד" אין קובץ תוסף'
  }
}

Step 'התקנה נקייה'
Install $full
$exe = Join-Path $app 'bin\responsa_helper.exe'
foreach ($file in 'bin\responsa_helper.exe', 'lib\sqlite3.dll', 'OtzariaResponsa.otzplugin', 'uninstall.exe', 'icon.ico') {
  Check (Test-Path (Join-Path $app $file)) "קיים $file"
}
Check ((Get-ItemProperty $runKey).OtzariaResponsa -eq "`"$exe`" --logon") 'ערך ההפעלה בכניסה ל-Windows'
Check ((Get-ItemProperty $uninstallKey).DisplayVersion -eq $version) 'רשומה ב"אפליקציות מותקנות"'
Check (Test-Path $shortcut) 'קיצור בתפריט התחל'
Check (LogHas 'Plugin offer: none \(Otzaria not found\)') 'בלי אוצריא: לא מוצעת התקנת התוסף'

Step 'השירות רץ ונקודת הזיהוי עונה לאתר החנות'
$url = 'http://127.0.0.1:39700/.well-known/otzaria-service'
$answered = Wait-Until { try { (Invoke-WebRequest $url -TimeoutSec 2).StatusCode -eq 200 } catch { $false } }
Check $answered 'השירות עלה אחרי ההתקנה'
if ($answered) {
  $response = Invoke-WebRequest $url -Headers @{ Origin = 'https://otzaria.org' }
  $body = $response.Content | ConvertFrom-Json
  Check ($body.protocolVersion -eq 1 -and $body.serviceId -eq $manifest.id -and $body.serviceVersion -eq $version) "תשובת הזיהוי: $($response.Content)"
  Check ("$($response.Headers['Access-Control-Allow-Origin'])" -eq 'https://otzaria.org') 'CORS לאתר החנות'
  $health = Invoke-WebRequest 'http://127.0.0.1:39700/health' -Headers @{ Origin = 'https://otzaria.org' } -SkipHttpErrorCheck
  Check ($health.StatusCode -eq 403) 'שאר השירות סגור לדפדפן'
}

Step 'מה המתקין מציע לפי אוצריא והתוסף שבה'
Set-FakeOtzaria '0.9.97'
Install $full
Check (LogHas 'too old') 'אוצריא ישנה מ-minAppVersion: בלי הצעה'
Set-FakeOtzaria '1.0.0'
Install $full
Check (LogHas 'Plugin offer: install') 'אוצריא בלי התוסף: מוצעת התקנה'
Set-FakePlugin '0.0.1'
Install $full
Check (LogHas 'Plugin offer: update') 'תוסף ישן: מוצע עדכון'
Set-FakePlugin $version
Install $full
Check (LogHas 'already current') 'תוסף בגרסה הזו: אין מה להציע'
Remove-Item $otzariaDir, $installed -Recurse -Force

Step '"שירות בלבד" מעל המתקין המלא'
Install $lite
Check (-not (Test-Path (Join-Path $app 'OtzariaResponsa.otzplugin'))) 'קובץ התוסף הישן נמחק'
Check (Test-Path $exe) 'השירות מותקן'

Step 'הסרה שקטה: ברירת המחדל שומרת את הנתונים'
Uninstall @('/S')
Check (-not (Test-Path $app)) 'תיקיית ההתקנה נמחקה'
Check ($null -eq (Get-ItemProperty $runKey).OtzariaResponsa) 'ערך ההפעלה הוסר'
Check (-not (Test-Path $shortcut)) 'הקיצור הוסר'
Check (Test-Path $data) 'נתוני השירות נשמרו'

Step 'הסרה רגילה ומלאה'
Install $full
Uninstall @('/S', '/MODE=regular')
Check (Wait-Until { -not (Test-Path $data) }) 'נתוני השירות נמחקו'
Install $full
Set-FakePlugin '0.0.1'
Uninstall @('/S', '/MODE=full')
Check (LogHas 'Plugin removal: exit code') 'הסרה מלאה פנתה לשירות להסרת התוסף'
Remove-Item $installed -Recurse -Force -ErrorAction SilentlyContinue

Step 'שדרוג מהתקנת Inno: המסיר הקודם רץ ונעלם'
New-Item -ItemType Directory -Force -Path $app | Out-Null
$marker = Join-Path $work 'inno-uninstaller-ran.txt'
$fake = Build-Stub 'unins000' @"
Section
  FileOpen `$0 "$marker" w
  FileWrite `$0 `$CMDLINE
  FileClose `$0
  DeleteRegKey HKCU "Software\Microsoft\Windows\CurrentVersion\Uninstall\{8C1E4D2A-5B7F-4E3A-9C61-2F0B7A9D4E15}_is1"
SectionEnd
"@
Copy-Item $fake (Join-Path $app 'unins000.exe')
New-Item -Path $innoKey -Force | Out-Null
Set-ItemProperty -Path $innoKey -Name UninstallString -Value "`"$(Join-Path $app 'unins000.exe')`""
Install $full
Check ((Test-Path $marker) -and (Get-Content $marker -Raw) -match '/VERYSILENT') 'המסיר הקודם הורץ בשקט'
Check (-not (Test-Path $innoKey)) 'הרשומה הקודמת הוסרה'
Check (-not (Test-Path (Join-Path $app 'unins000.exe'))) 'unins000.exe נמחק'
Uninstall @('/S', '/MODE=regular')

if (Test-Path $log) { Step 'היומן האחרון'; Get-Content $log -Encoding Unicode | Write-Host }
if ($script:failures) { throw "$($script:failures) בדיקות מתקין נכשלו" }
Write-Host 'כל בדיקות המתקין עברו.'
