'use strict';
/** Pure helpers (no Firebase) so they can be unit-tested. */

const SUPPORTED_LANGS = Object.freeze(['ar', 'en', 'es', 'fr', 'it', 'fa', 'hi', 'ur']);
const FLIGHT_MIN_MINUTES = 25;
const FLIGHT_MAX_MINUTES = 35;
const WAITING_MAX_DAYS = 21;                     // a letter waits in the queue up to 3 weeks for someone available, then expires
const WAITING_MAX_MS = WAITING_MAX_DAYS * 24 * 3600 * 1000;
const RETENTION_DAYS = 30;                      // letters are deleted after 30 days

function normLang(l) {
  const c = String(l || '').toLowerCase().slice(0, 2);
  return SUPPORTED_LANGS.includes(c) ? c : 'en';
}

/** Minutes east of UTC from the device, clamped to real-world values. */
function clampTz(v) {
  const n = Math.trunc(Number(v));
  if (!Number.isFinite(n)) return 0;
  return Math.max(-840, Math.min(840, n));
}

/** "Today" for a person = the calendar day on THEIR clock. */
function dayKey(nowMs, tzOffsetMinutes) {
  return new Date(nowMs + clampTz(tzOffsetMinutes) * 60000).toISOString().slice(0, 10);
}

/** Bushra's flight: 25–35 minutes (whole seconds). */
function flightMs(rng = Math.random) {
  const minutes = FLIGHT_MIN_MINUTES + rng() * (FLIGHT_MAX_MINUTES - FLIGHT_MIN_MINUTES);
  return Math.round(minutes * 60) * 1000;
}

module.exports = { SUPPORTED_LANGS, FLIGHT_MIN_MINUTES, FLIGHT_MAX_MINUTES, WAITING_MAX_DAYS, WAITING_MAX_MS, RETENTION_DAYS, normLang, clampTz, dayKey, flightMs };
