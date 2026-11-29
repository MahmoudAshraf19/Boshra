'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const { dayKey, clampTz, flightMs, normLang } = require('../post/logic');
const { pushFor, PUSH } = require('../post/push_strings');

test('dayKey follows the person\'s own clock', () => {
  const t = Date.UTC(2026, 10, 23, 22, 30); // 22:30 UTC
  assert.equal(dayKey(t, 0), '2026-11-23');
  assert.equal(dayKey(t, 120), '2026-11-24');   // Cairo (UTC+2) is already tomorrow
  assert.equal(dayKey(t, -300), '2026-11-23');  // New York
  assert.equal(dayKey(t, 'garbage'), '2026-11-23');
  assert.equal(clampTz(99999), 840);
  assert.equal(clampTz(-99999), -840);
});

test('flight is 25–35 minutes whatever the random number', () => {
  assert.equal(flightMs(() => 0), 25 * 60000);
  assert.equal(flightMs(() => 0.999999), 35 * 60000);
  for (let i = 0; i < 500; i++) {
    const m = flightMs() / 60000;
    assert.ok(m >= 25 && m <= 35, `out of range: ${m}`);
  }
});

test('language normalisation + push text exists for all 8 languages', () => {
  assert.equal(normLang('AR-EG'), 'ar');
  assert.equal(normLang('zh'), 'en');
  for (const l of ['ar', 'en', 'es', 'fr', 'it', 'fa', 'hi', 'ur']) {
    assert.ok(PUSH[l].title && PUSH[l].body, l);
  }
  assert.equal(pushFor('xx'), PUSH.en);
});
