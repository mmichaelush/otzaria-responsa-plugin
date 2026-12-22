// שני המתקינים של כל גרסה: המלא (שירות ותוסף) ו"שירות בלבד". ההתקנה עצמה
// נבדקת ב-CI (installer/test-installer.ps1); כאן מה שנארז בכל אחד ומה שה-CI
// חייב לעשות כדי שחנות אוצריא תקבל את המתקין.
'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const read = (...parts) => fs.readFileSync(path.join(__dirname, '..', '..', ...parts), 'utf8');
const script = read('installer', 'OtzariaResponsa.nsi');
const ci = read('.github', 'workflows', 'ci.yml');
const Domain = require('../js/responsa-domain.js');

/** השורות ש-makensis רואה, לפי `!ifdef LITE` / `!ifndef LITE`. */
function preprocessed(lite) {
  const stack = [];
  return script
    .split(/\r?\n/)
    .filter((line) => {
      const directive = line.trim().match(/^!(ifdef|ifndef|else|endif)\b\s*(\w*)/);
      if (!directive) return stack.every(Boolean);
      const [, kind, name] = directive;
      if (kind === 'ifdef') stack.push(name === 'LITE' ? lite : true);
      else if (kind === 'ifndef') stack.push(name === 'LITE' ? !lite : true);
      else if (kind === 'else') stack.push(!stack.pop());
      else stack.pop();
      return false;
    })
    .join('\n');
}

test('המתקין המלא אורז את התוסף ומציע להתקין אותו', () => {
  const full = preprocessed(false);
  assert.match(full, /File "staging\\\$\{PLUGIN_FILE\}"/);
  assert.match(full, /MUI_FINISHPAGE_RUN_FUNCTION InstallPlugin/);
  assert.match(full, /OutFile "output\\OtzariaResponsa-Setup-/);
});

test('"שירות בלבד": בלי קובץ התוסף, בלי הצעה להתקין, ובשם משלו', () => {
  const lite = preprocessed(true);
  assert.doesNotMatch(lite, /File "staging\\\$\{PLUGIN_FILE\}"/);
  assert.doesNotMatch(lite, /MUI_FINISHPAGE_RUN/);
  assert.match(lite, /File "staging\\bin\\\$\{HELPER\}"/);
  // שם שאינו נתפס ב-OtzariaResponsa-Setup-* (העותק הקבוע של המלא ב-CI).
  assert.match(lite, /OutFile "output\\OtzariaResponsa-Service-/);
  // הבהרת הרישיון נשארת גם כאן.
  assert.match(lite, /רישיון לבר אילן/);
  assert.match(lite, /חנות/);
});

test('build.ps1 בונה את שני המתקינים, והקישורים הקבועים תואמים ל-CI', () => {
  assert.match(read('installer', 'build.ps1'), /\/DLITE/);
  for (const url of [Domain.Links.setup, Domain.Links.serviceSetup]) {
    const file = url.split('/').pop();
    assert.match(url, /\/releases\/latest\/download\//);
    assert.ok(ci.includes('dist/' + file), file + ' אינו מצורף לגרסה');
  }
  assert.notEqual(Domain.Links.setup, Domain.Links.serviceSetup);
});

test('ה-CI בונה, בודק ומאשר את הבנייה, לפי דרישות החנות', () => {
  const installer = ci.slice(ci.indexOf('\n  installer:'), ci.indexOf('\n  release:'));
  assert.match(installer, /attestations: write/);
  assert.match(installer, /id-token: write/);
  const order = ['./installer/build.ps1', './installer/test-installer.ps1', 'actions/attest-build-provenance@'];
  const at = order.map((step) => installer.indexOf(step));
  assert.ok(at.every((index, i) => index > (i ? at[i - 1] : 0)), order.join(' → '));
});
