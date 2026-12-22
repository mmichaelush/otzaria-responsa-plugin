// שני המתקינים של כל גרסה: המלא (שירות ותוסף) ו"שירות בלבד" לחנות. שגיאה
// כאן מתגלה רק אצל מי שהתקין, ולכן נבדק כאן מה שנארז בכל אחד.
'use strict';

const test = require('node:test');
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');

const read = (...parts) => fs.readFileSync(path.join(__dirname, '..', '..', ...parts), 'utf8');
const script = read('installer', 'OtzariaResponsa.iss');

/** השורות ש-Inno רואה, לפי `#ifdef Lite` / `#ifndef Lite`. */
function preprocessed(lite) {
  const stack = [];
  return script
    .split(/\r?\n/)
    .filter((line) => {
      const directive = line.trim().match(/^#(ifdef|ifndef|else|endif)\b\s*(\w*)/);
      if (!directive) return stack.every(Boolean);
      const [, kind, name] = directive;
      if (kind === 'ifdef') stack.push(name === 'Lite' ? lite : true);
      else if (kind === 'ifndef') stack.push(name === 'Lite' ? !lite : true);
      else if (kind === 'else') stack.push(!stack.pop());
      else stack.pop();
      return false;
    })
    .join('\n');
}

const section = (text, name) => (text.split('[' + name + ']')[1] || '').split(/^\[\w+\]$/m)[0];

test('המתקין המלא אורז את התוסף ומציע להתקין אותו', () => {
  const full = preprocessed(false);
  assert.match(section(full, 'Files'), /\{#PluginFile\}/);
  assert.match(section(full, 'Run'), /PluginRunLabel/);
});

test('"שירות בלבד": בלי קובץ התוסף, בלי הצעה להתקין, ובשם משלו', () => {
  const lite = preprocessed(true);
  assert.doesNotMatch(section(lite, 'Files'), /PluginFile/);
  assert.doesNotMatch(section(lite, 'Run'), /PluginFile/);
  assert.match(section(lite, 'Files'), /\{#HelperExe\}/);
  // שם שאינו נתפס ב-OtzariaResponsa-Setup-* (העותק הקבוע של המלא ב-CI).
  assert.match(section(lite, 'Setup'), /OutputBaseFilename=OtzariaResponsa-Service-\{#AppVersion\}/);
  // הבהרת הרישיון נשארת גם כאן.
  assert.match(lite, /WelcomeLabel2=.*רישיון לבר אילן/);
  assert.match(lite, /חנות/);
});

test('build.ps1 בונה את שני המתקינים, וה-CI מצרף את שניהם לגרסה', () => {
  assert.match(read('installer', 'build.ps1'), /\/DLite=1/);
  const ci = read('.github', 'workflows', 'ci.yml');
  assert.match(ci, /dist\/OtzariaResponsa-Service\.exe/);
});
