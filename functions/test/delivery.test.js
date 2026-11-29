'use strict';
const test = require('node:test');
const assert = require('node:assert/strict');
const { createFakeDb, FieldValue, Timestamp } = require('./fake_firestore');
const { createDelivery } = require('../post/delivery');

const MIN = 60000, DAY = 24 * 3600 * 1000;
const T0 = Date.UTC(2026, 10, 23, 12, 0); // 12:00 UTC

function setup() {
  const clock = { now: T0 };
  const db = createFakeDb(() => clock.now);
  const sent = [];
  let failWith = null;
  const getMessaging = () => ({ send: async (m) => { if (failWith) { const e = new Error('x'); e.code = failWith; throw e; } sent.push(m); } });
  const logger = { warn() {}, error() {}, info() {} };
  const d = createDelivery({ db, FieldValue, Timestamp, getMessaging, logger });
  const user = (uid, o = {}) => db.collection('users').doc(uid).set({ lang: 'ar', tzOffset: 0, eligible: true, fcmToken: 'tok-' + uid, rand: Math.random(), lastReceivedDay: null, ...o });
  const letter = (id, o = {}) => db.collection('letters').doc(id).set({
    senderUid: 'S', receiverUid: null, text: 'اللهم ارزقه السكينة', lang: 'ar', status: 'flying',
    createdAt: Timestamp.fromMillis(clock.now - 40 * MIN), returnAt: Timestamp.fromMillis(clock.now - 5 * MIN), ...o,
  });
  return { clock, db, sent, d, user, letter, setFail: (c) => { failWith = c; } };
}

test('nobody available → the letter waits in the queue (not lost)', async () => {
  const t = setup();
  await t.letter('L1');
  const r = await t.d.runDue(t.clock.now);
  assert.deepEqual(r, { due: 1, delivered: 0, queued: 1 });
  assert.equal(t.db._raw('letters', 'L1').status, 'waiting');
  const w = t.db._raw('waitingLetters', 'L1');
  assert.equal(w.lang, 'ar');
  assert.equal(w.senderUid, 'S');
  assert.equal(t.sent.length, 0);
});

test('later an available person appears → the waiting letter goes to them and leaves the queue', async () => {
  const t = setup();
  await t.letter('L1');
  await t.d.runDue(t.clock.now);
  await t.user('B');
  const id = await t.d.drainForUser('B', 'ar', t.clock.now);
  assert.equal(id, 'L1');
  const L = t.db._raw('letters', 'L1');
  assert.equal(L.status, 'delivered');
  assert.equal(L.receiverUid, 'B');
  assert.equal(t.db._raw('waitingLetters', 'L1'), undefined);
  assert.equal(t.db._raw('users', 'B').lastReceivedDay, '2026-11-23');
  // and only ONE per day: a second waiting letter must not reach B today
  await t.letter('L2', { createdAt: Timestamp.fromMillis(t.clock.now - 30 * MIN) });
  await t.d.runDue(t.clock.now);
  assert.equal(await t.d.drainForUser('B', 'ar', t.clock.now), null);
  assert.equal(t.db._raw('letters', 'L2').status, 'waiting');
});

test('the periodic drain delivers the queue, oldest first, one letter per person per day', async () => {
  const t = setup();
  await t.letter('L1');
  await t.letter('L2', { senderUid: 'S2' });
  await t.d.runDue(t.clock.now);
  assert.equal(t.db._ids('waitingLetters').length, 2);
  await t.user('B'); // a single receiver
  let r = await t.d.runDrain(t.clock.now);
  assert.equal(r.delivered, 1);
  assert.equal(t.db._raw('letters', 'L1').status, 'delivered', 'oldest first');
  assert.equal(t.db._raw('letters', 'L2').status, 'waiting');
  r = await t.d.runDrain(t.clock.now); // same day → B is not available again
  assert.equal(r.delivered, 0);
  t.clock.now += DAY; // tomorrow B is available again
  r = await t.d.runDrain(t.clock.now);
  assert.equal(r.delivered, 1);
  assert.equal(t.db._raw('letters', 'L2').status, 'delivered');
  assert.equal(t.db._ids('waitingLetters').length, 0);
});

test('a push notification with the letter id goes out in the receiver\'s language', async () => {
  const t = setup();
  await t.user('B');
  await t.letter('L1');
  const r = await t.d.runDue(t.clock.now);
  assert.equal(r.delivered, 1);
  assert.equal(t.sent.length, 1);
  assert.equal(t.sent[0].token, 'tok-B');
  assert.equal(t.sent[0].data.type, 'post');
  assert.equal(t.sent[0].data.letterId, 'L1');
  assert.match(t.sent[0].notification.title, /بُشرى/);
  assert.equal(t.db._raw('letters', 'L1').notifyOk, true);
});

test('never your own letter · languages never mix · flights are not cut short', async () => {
  const t = setup();
  await t.user('S'); // the sender is the only available person
  await t.letter('L1');
  await t.d.runDue(t.clock.now);
  assert.equal(t.db._raw('letters', 'L1').status, 'waiting');
  assert.equal(await t.d.drainForUser('S', 'ar', t.clock.now), null);

  await t.user('E', { lang: 'en' }); // wrong language
  assert.equal((await t.d.runDrain(t.clock.now)).delivered, 0);
  await t.user('A', { lang: 'ar' });
  assert.equal((await t.d.runDrain(t.clock.now)).delivered, 1);
  assert.equal(t.db._raw('letters', 'L1').receiverUid, 'A');

  // still flying (returnAt in the future) → runDue ignores it, claim refuses it
  await t.letter('L9', { returnAt: Timestamp.fromMillis(t.clock.now + 10 * MIN) });
  await t.user('C');
  assert.equal((await t.d.runDue(t.clock.now)).due, 0);
  const res = await t.d.claim(t.db.collection('letters').doc('L9'), t.db.collection('users').doc('C'), t.clock.now);
  assert.equal(res.gone, true);
});

test('3 letters, 2 available people → 2 delivered now, 1 queued', async () => {
  const t = setup();
  await t.user('B');
  await t.user('C');
  await t.letter('L1', { senderUid: 'S1' });
  await t.letter('L2', { senderUid: 'S2' });
  await t.letter('L3', { senderUid: 'S3' });
  const r = await t.d.runDue(t.clock.now);
  assert.deepEqual(r, { due: 3, delivered: 2, queued: 1 });
  const statuses = ['L1', 'L2', 'L3'].map((id) => t.db._raw('letters', id).status).sort();
  assert.deepEqual(statuses, ['delivered', 'delivered', 'waiting']);
  const receivers = new Set(['L1', 'L2', 'L3'].map((id) => t.db._raw('letters', id).receiverUid).filter(Boolean));
  assert.equal(receivers.size, 2, 'each person got one');
});

test('letters that wait too long expire; stale queue entries are cleaned', async () => {
  const t = setup();
  await t.letter('OLD', { createdAt: Timestamp.fromMillis(t.clock.now - 22 * DAY), status: 'waiting' });
  await t.db.collection('waitingLetters').doc('OLD').set({ lang: 'ar', senderUid: 'S', createdAt: Timestamp.fromMillis(t.clock.now - 22 * DAY), enqueuedAt: Timestamp.fromMillis(t.clock.now - 21 * DAY) });
  const r = await t.d.runDrain(t.clock.now);
  assert.equal(r.expired, 1);
  assert.equal(t.db._raw('letters', 'OLD').status, 'expired');
  assert.equal(t.db._raw('waitingLetters', 'OLD'), undefined);

  // queue entry whose letter was purged
  await t.db.collection('waitingLetters').doc('GHOST').set({ lang: 'ar', senderUid: 'S', createdAt: Timestamp.fromMillis(t.clock.now), enqueuedAt: Timestamp.fromMillis(t.clock.now) });
  await t.user('B');
  assert.equal(await t.d.drainForUser('B', 'ar', t.clock.now), null);
  assert.equal(t.db._raw('waitingLetters', 'GHOST'), undefined);
});

test('blocked / not-receiving people are skipped; a dead push token turns receiving off', async () => {
  const t = setup();
  await t.user('X', { blocked: true });
  await t.user('Y', { eligible: false });
  await t.letter('L1');
  assert.equal((await t.d.runDue(t.clock.now)).queued, 1);

  await t.user('Z');
  t.setFail('messaging/registration-token-not-registered');
  const r = await t.d.runDrain(t.clock.now);
  assert.equal(r.delivered, 1); // it was handed over...
  assert.equal(t.db._raw('letters', 'L1').notifyOk, false); // ...but the push failed
  assert.equal(t.db._raw('users', 'Z').eligible, false); // so Z won't be picked while the token is dead
  assert.equal(t.db._raw('users', 'Z').fcmToken, undefined);
});
