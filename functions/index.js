'use strict';
/**
 * Bushra's Post (بريد بُشرى) – Cloud Functions (2nd gen, Node 24, firebase-functions v7).
 *
 * Callable (called from the app, anonymous Auth + App Check):
 *   postRegister  – consent + FCM token + language + time zone (who may receive letters)
 *   postSend      – moderate → store a letter (one per day per person) → Bushra "flies" 25–35 min
 *   postStatus    – what the app needs: the waiting letter for me, the state of mine, can I send today
 *   postRead      – the receiver pressed "Done"
 *   postReport    – the receiver reported a letter (it is removed immediately)
 *   postDeleteMe  – delete everything about me (privacy)
 *
 * Scheduled:
 *   postDeliver   – every minute: letters whose flight just ended → a receiver now, or into the WAITING QUEUE
 *   postDrain     – every 10 minutes: the waiting queue, oldest first (people become available again each new day);
 *                   once a day (03:00 UTC) also deletes letters older than 30 days
 *   (+ postStatus hands the oldest waiting letter to an available person the moment they open the app)
 *
 * Delivery rules (post/delivery.js): same language · never the sender · max ONE letter per person per day · push notification.
 *
 * Firestore (clients have NO direct access – see firestore.rules):
 *   users/{uid}           consent, receive, eligible, fcmToken, lang, tzOffset, rand, lastSentDay, lastReceivedDay, strikes, blocked
 *   letters/{id}          senderUid, receiverUid, text, lang, status (flying|waiting|delivered|read|removed|expired),
 *                         createdAt, returnAt, deliveredAt, readAt, notifiedAt, notifyOk
 *   waitingLetters/{id}   the waiting queue: lang, senderUid, createdAt, enqueuedAt (the text stays in letters/{id})
 */
const { setGlobalOptions } = require('firebase-functions/options');
const { onCall, HttpsError } = require('firebase-functions/https');
const { onSchedule } = require('firebase-functions/scheduler');
const logger = require('firebase-functions/logger');

const { normLang, clampTz, dayKey, flightMs, RETENTION_DAYS } = require('./post/logic');

// Keep in sync with the app (PostConfig.region). Pick the region closest to your Firestore database.
const REGION = 'europe-west1';
setGlobalOptions({ region: REGION, maxInstances: 10 });

// true = only calls from your genuine app (Play Integrity) are accepted. While developing, register a
// debug token in Firebase console → App Check, or temporarily set this to false.
const ENFORCE_APP_CHECK = false;
const CALL = { enforceAppCheck: ENFORCE_APP_CHECK };

// Lazy-initialize heavy Admin SDK & moderation modules so Firebase CLI
// deployment discovery finishes well under its 10s timeout.
let _rt = null;
function runtime() {
  if (!_rt) {
    const { initializeApp, getApps, getApp } = require('firebase-admin/app');
    const { getFirestore, FieldValue, Timestamp } = require('firebase-admin/firestore');
    const { getMessaging } = require('firebase-admin/messaging');
    const { getAuth } = require('firebase-admin/auth');
    const { createDelivery } = require('./post/delivery');
    const app = getApps().some((a) => a.name === '[DEFAULT]') ? getApp() : initializeApp();
    const db = getFirestore(app, 'boshra');
    const delivery = createDelivery({ db, FieldValue, Timestamp, getMessaging, logger });
    _rt = { db, FieldValue, Timestamp, getAuth, delivery };
  }
  return _rt;
}

let _moderate = null;
function runModerate(text) {
  if (!_moderate) _moderate = require('./post/moderation').moderate;
  return _moderate(text);
}

const MAX_STRIKES = 3;
const SEND_COOLDOWN_MS = 20 * 3600 * 1000; // 20-hour server-side cooldown (immune to client tzOffset spoofing)
const RECEIVE_COOLDOWN_MS = 20 * 3600 * 1000;
const REPORT_REASONS = new Set(['inappropriate', 'contact', 'name', 'hate', 'spam', 'other']);

function uidOf(request) {
  if (!request.auth || !request.auth.uid) throw new HttpsError('unauthenticated', 'Sign-in required.');
  return request.auth.uid;
}
const str = (v, max) => (typeof v === 'string' ? v.slice(0, max) : '');
const ms = (ts) => (ts && typeof ts.toMillis === 'function' ? ts.toMillis() : null);

// ───────────────────────────────────────────────────────────────── register
exports.postRegister = onCall(CALL, async (request) => {
  const { db, FieldValue } = runtime();
  const uid = uidOf(request);
  const d = request.data || {};
  const consent = d.consent === true;
  const receive = consent && d.receive === true;
  const token = typeof d.token === 'string' && d.token.length > 20 && d.token.length < 4096 ? d.token : null;
  const ref = db.collection('users').doc(uid);

  await db.runTransaction(async (tx) => {
    const snap = await tx.get(ref);
    const cur = snap.exists ? snap.data() : {};
    if (cur.blocked) throw new HttpsError('permission-denied', 'blocked');
    const patch = {
      lang: normLang(d.lang),
      tzOffset: clampTz(d.tzOffset),
      consent,
      receive,
      fcmToken: consent ? token : null,
      eligible: !!(receive && token),
      appVersion: str(d.appVersion, 20),
      platform: str(d.platform, 10),
      updatedAt: FieldValue.serverTimestamp(),
    };
    if (!snap.exists) {
      patch.createdAt = FieldValue.serverTimestamp();
      patch.rand = Math.random(); // random pivot used to pick receivers fairly
      patch.strikes = 0;
      patch.lastSentDay = null;
      patch.lastReceivedDay = null;
    }
    if (consent && !cur.consentAt) patch.consentAt = FieldValue.serverTimestamp();
    tx.set(ref, patch, { merge: true });
  });
  return { ok: true };
});

// ───────────────────────────────────────────────────────────────── send
exports.postSend = onCall(CALL, async (request) => {
  const { db, FieldValue, Timestamp } = runtime();
  const uid = uidOf(request);
  const d = request.data || {};
  const tz = clampTz(d.tzOffset);
  const lang = normLang(d.lang);

  const verdict = runModerate(str(d.text, 1200));
  if (!verdict.ok) {
    logger.info('post_rejected', { code: verdict.code }); // never log the text itself
    throw new HttpsError('invalid-argument', 'letter_rejected', { code: verdict.code });
  }

  const now = Date.now();
  const today = dayKey(now, tz);
  const userRef = db.collection('users').doc(uid);
  const letterRef = db.collection('letters').doc();
  const returnAtMs = now + flightMs();

  await db.runTransaction(async (tx) => {
    const us = await tx.get(userRef);
    if (!us.exists || us.data().consent !== true) throw new HttpsError('failed-precondition', 'consent_required');
    const u = us.data();
    if (u.blocked) throw new HttpsError('permission-denied', 'blocked');
    const lastSentMs = typeof u.lastSentAtMs === 'number' ? u.lastSentAtMs : ms(u.lastSentAt);
    if (lastSentMs !== null && (now - lastSentMs) < SEND_COOLDOWN_MS) {
      throw new HttpsError('already-exists', 'daily_limit');
    }
    if (u.lastSentDay === today) throw new HttpsError('already-exists', 'daily_limit');
    tx.set(letterRef, {
      senderUid: uid,
      receiverUid: null,
      text: verdict.text,
      lang,
      status: 'flying',
      createdAt: FieldValue.serverTimestamp(),
      returnAt: Timestamp.fromMillis(returnAtMs),
      deliveredAt: null,
      readAt: null,
      notifiedAt: null,
      notifyOk: null,
      reports: 0,
    });
    tx.update(userRef, {
      lastSentDay: today,
      lastSentAt: FieldValue.serverTimestamp(),
      lastSentAtMs: now,
      lastLetterId: letterRef.id,
      lang,
      tzOffset: tz,
    });
  });
  return { letterId: letterRef.id, returnAtMs };
});

// ───────────────────────────────────────────────────────────────── status
exports.postStatus = onCall(CALL, async (request) => {
  const { db, delivery } = runtime();
  const uid = uidOf(request);
  const tz = clampTz((request.data || {}).tzOffset);
  const now = Date.now();
  const us = await db.collection('users').doc(uid).get();
  const u = us.exists ? us.data() : {};

  // 1) a letter waiting for me (delivered, not yet marked "Done")
  const readInbox = async () => {
    const q = await db
      .collection('letters')
      .where('receiverUid', '==', uid)
      .where('status', '==', 'delivered')
      .orderBy('deliveredAt', 'desc')
      .limit(1)
      .get();
    if (q.empty) return null;
    const l = q.docs[0].data();
    return { id: q.docs[0].id, text: l.text, lang: l.lang, deliveredAtMs: ms(l.deliveredAt) };
  };
  let inbox = await readInbox();
  // Available (receiving on, nothing waiting for them, no letter yet today) → the oldest letter in the waiting queue
  // is handed over right now. No push: they are looking at the app.
  const lastRecMs = typeof u.lastReceivedAtMs === 'number' ? u.lastReceivedAtMs : ms(u.lastReceivedAt);
  const receiveCoolingDown = lastRecMs !== null && (now - lastRecMs) < RECEIVE_COOLDOWN_MS;
  if (!inbox && u.eligible && !u.blocked && !receiveCoolingDown && u.lastReceivedDay !== dayKey(now, tz)) {
    try {
      if (await delivery.drainForUser(uid, u.lang, now)) inbox = await readInbox();
    } catch (e) {
      logger.warn('drainForUser failed', { message: String(e && e.message) });
    }
  }

  // 2) the letter I sent today
  let outbox = null;
  if (u.lastLetterId) {
    const ls = await db.collection('letters').doc(u.lastLetterId).get();
    if (ls.exists && ls.data().senderUid === uid) {
      const l = ls.data();
      outbox = {
        id: ls.id,
        status: l.status,
        createdAtMs: ms(l.createdAt),
        returnAtMs: ms(l.returnAt),
        deliveredAtMs: ms(l.deliveredAt),
        readAtMs: ms(l.readAt),
      };
    }
  }

  const lastSentMs = typeof u.lastSentAtMs === 'number' ? u.lastSentAtMs : ms(u.lastSentAt);
  const sendCoolingDown = lastSentMs !== null && (now - lastSentMs) < SEND_COOLDOWN_MS;

  return {
    serverNowMs: now,
    inbox,
    outbox,
    canSend: !sendCoolingDown && u.lastSentDay !== dayKey(now, tz) && !u.blocked,
    consent: u.consent === true,
    receive: u.receive === true,
    blocked: u.blocked === true,
  };
});

// ───────────────────────────────────────────────────────────────── read / report
exports.postRead = onCall(CALL, async (request) => {
  const { db, FieldValue } = runtime();
  const uid = uidOf(request);
  const id = str((request.data || {}).letterId, 64);
  if (!id) throw new HttpsError('invalid-argument', 'letterId');
  const ref = db.collection('letters').doc(id);
  await db.runTransaction(async (tx) => {
    const s = await tx.get(ref);
    if (!s.exists || s.data().receiverUid !== uid) throw new HttpsError('permission-denied', 'not_yours');
    if (s.data().status === 'delivered') tx.update(ref, { status: 'read', readAt: FieldValue.serverTimestamp() });
  });
  return { ok: true };
});

exports.postReport = onCall(CALL, async (request) => {
  const { db, FieldValue } = runtime();
  const uid = uidOf(request);
  const d = request.data || {};
  const id = str(d.letterId, 64);
  const reason = REPORT_REASONS.has(d.reason) ? d.reason : 'other';
  if (!id) throw new HttpsError('invalid-argument', 'letterId');
  const ref = db.collection('letters').doc(id);

  await db.runTransaction(async (tx) => {
    const s = await tx.get(ref);
    if (!s.exists || s.data().receiverUid !== uid) throw new HttpsError('permission-denied', 'not_yours');
    const l = s.data();
    if (l.status === 'removed') return;
    const senderRef = db.collection('users').doc(l.senderUid);
    const ss = await tx.get(senderRef);
    tx.update(ref, { status: 'removed', reportReason: reason, reportedAt: FieldValue.serverTimestamp(), reports: FieldValue.increment(1) });
    if (ss.exists) {
      const strikes = (ss.data().strikes || 0) + 1;
      const patch = { strikes };
      if (strikes >= MAX_STRIKES) Object.assign(patch, { blocked: true, eligible: false });
      tx.update(senderRef, patch);
    }
  });
  return { ok: true };
});

// ───────────────────────────────────────────────────────────────── delete my data
exports.postDeleteMe = onCall(CALL, async (request) => {
  const { db, getAuth } = runtime();
  const uid = uidOf(request);
  let deleted = 0;
  for (const field of ['senderUid', 'receiverUid']) {
    for (let guard = 0; guard < 20; guard++) {
      const q = await db.collection('letters').where(field, '==', uid).limit(400).get();
      if (q.empty) break;
      const batch = db.batch();
      q.docs.forEach((d) => {
        batch.delete(d.ref);
        batch.delete(db.collection('waitingLetters').doc(d.id)); // no-op when it is not in the queue
      });
      await batch.commit();
      deleted += q.size;
    }
  }
  await db.collection('users').doc(uid).delete();
  try {
    await getAuth().deleteUser(uid);
  } catch (e) {
    logger.warn('deleteUser failed', { message: String(e && e.message) });
  }
  return { ok: true, deleted };
});

// ───────────────────────────────────────────────────────────────── delivery + drain + retention (every 60 minutes = 24 req/day)
async function purgeOld() {
  const { db, Timestamp } = runtime();
  const cutoff = Timestamp.fromMillis(Date.now() - RETENTION_DAYS * 24 * 3600 * 1000);
  let total = 0;
  for (let i = 0; i < 20; i++) {
    const q = await db.collection('letters').where('createdAt', '<', cutoff).limit(400).get();
    if (q.empty) break;
    const batch = db.batch();
    q.docs.forEach((d) => {
      batch.delete(d.ref);
      batch.delete(db.collection('waitingLetters').doc(d.id));
    });
    await batch.commit();
    total += q.size;
  }
  logger.info('purged letters', { total });
}

exports.postDeliver = onSchedule({ schedule: 'every 15 minutes', timeZone: 'UTC', timeoutSeconds: 300, retryCount: 0 }, async () => {
  const { delivery } = runtime();
  const now = new Date();
  const due = await delivery.runDue(now.getTime());
  if (due.due) logger.info('post_due', due);
  const drain = await delivery.runDrain(now.getTime());
  if (drain.waiting || drain.expired) logger.info('post_drain', drain);
  if (now.getUTCHours() === 3) await purgeOld(); // once a day
});
