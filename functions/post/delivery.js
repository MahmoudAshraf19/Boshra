'use strict';
/**
 * Delivery engine of Bushra's Post: flight → (maybe) waiting queue → receiver.
 *
 *   letters/{id}          status: flying → delivered → read   (or flying → waiting → delivered, … expired / removed)
 *   waitingLetters/{id}   the WAITING QUEUE: small docs {lang, senderUid, createdAt, enqueuedAt}, oldest first.
 *                         A letter whose flight is over but nobody is available waits here and goes to the first
 *                         available person (same language, not the sender, max ONE letter per person per day).
 *
 * Who is "available"?  receive turned on + valid FCM token + hasn't received a letter on THEIR calendar day.
 * The queue is drained (a) every minute for letters whose flight just ended, (b) every 10 minutes for the
 * whole queue (new day = people become available again), (c) instantly when an available person opens the app.
 *
 * Everything Firebase-specific is injected so the logic is unit-tested with an in-memory Firestore.
 */
const { dayKey, WAITING_MAX_MS } = require('./logic');
const { pushFor } = require('./push_strings');

function createDelivery({ db, FieldValue, Timestamp, getMessaging, logger }) {
  const ms = (ts) => (ts && typeof ts.toMillis === 'function' ? ts.toMillis() : null);
  const letters = () => db.collection('letters');
  const users = () => db.collection('users');
  const waiting = () => db.collection('waitingLetters');

  /** Up to 25 available-looking receivers of [lang], picked with a random pivot so everyone gets a fair turn. */
  async function findReceivers(lang) {
    const LIMIT = 25;
    const base = users().where('eligible', '==', true).where('lang', '==', lang);
    const pivot = Math.random();
    const a = await base.where('rand', '>=', pivot).orderBy('rand').limit(LIMIT).get();
    let docs = a.docs;
    if (docs.length < LIMIT) {
      const b = await base.where('rand', '<', pivot).orderBy('rand').limit(LIMIT - docs.length).get();
      docs = docs.concat(b.docs);
    }
    return docs;
  }

  /** Atomically hand one letter to one receiver (or say why not). */
  async function claim(letterRef, receiverRef, now) {
    return db.runTransaction(async (tx) => {
      const [ls, us] = await Promise.all([tx.get(letterRef), tx.get(receiverRef)]);
      const L = ls.data();
      const U = us.data();
      if (!L || (L.status !== 'flying' && L.status !== 'waiting')) return { gone: true };
      if (L.status === 'flying' && (ms(L.returnAt) || 0) > now) return { gone: true }; // flight not over yet
      if (L.senderUid === receiverRef.id) return { skip: true, same: true }; // never your own letter
      if (!U || !U.eligible || U.blocked || !U.fcmToken || U.lang !== L.lang) return { skip: true };
      const key = dayKey(now, U.tzOffset);
      if (U.lastReceivedDay === key) return { skip: true }; // max ONE letter per person per day
      tx.update(receiverRef, { lastReceivedDay: key, lastReceivedLetterId: letterRef.id });
      tx.update(letterRef, { status: 'delivered', receiverUid: receiverRef.id, deliveredAt: FieldValue.serverTimestamp() });
      tx.delete(waiting().doc(letterRef.id));
      return { token: U.fcmToken, lang: U.lang, uid: receiverRef.id };
    });
  }

  async function notify(uid, token, lang, letterId) {
    const lref = letters().doc(letterId);
    const txt = pushFor(lang);
    try {
      await getMessaging().send({
        token,
        notification: { title: txt.title, body: txt.body },
        data: { type: 'post', letterId },
        android: { priority: 'high', ttl: 24 * 3600 * 1000, notification: { channelId: 'bushra_post', tag: 'bushra_post' } },
        apns: { payload: { aps: { sound: 'default', 'thread-id': 'bushra_post' } } },
      });
      await lref.update({ notifiedAt: FieldValue.serverTimestamp(), notifyOk: true });
    } catch (e) {
      const code = String((e && e.code) || '');
      logger.warn('push failed', { code });
      await lref.update({ notifiedAt: FieldValue.serverTimestamp(), notifyOk: false }).catch(() => {});
      if (code.includes('registration-token-not-registered') || code.includes('invalid-argument') || code.includes('invalid-registration-token')) {
        await users().doc(uid).update({ eligible: false, fcmToken: FieldValue.delete() }).catch(() => {});
      }
    }
  }

  /**
   * Match letters [{id, senderUid, lang}] with receivers. Receivers are fetched ONCE per language per run and
   * shared between the letters (a person takes at most one). Returns the set of delivered letter ids.
   */
  async function deliverBatch(items, now) {
    const delivered = new Set();
    const byLang = new Map();
    for (const it of items) {
      if (!byLang.has(it.lang)) byLang.set(it.lang, []);
      byLang.get(it.lang).push(it);
    }
    for (const [lang, list] of byLang) {
      let receivers = [];
      try {
        receivers = await findReceivers(lang);
      } catch (e) {
        logger.error('findReceivers failed', { lang, message: String(e && e.message) });
      }
      if (!receivers.length) continue;
      const used = new Set();
      for (const it of list) {
        const lref = letters().doc(it.id);
        for (const r of receivers) {
          if (used.has(r.id) || r.id === it.senderUid) continue;
          const res = await claim(lref, r.ref, now);
          if (res.gone) break;
          if (res.skip) {
            if (!res.same) used.add(r.id);
            continue;
          }
          used.add(r.id);
          delivered.add(it.id);
          await notify(res.uid, res.token, res.lang, it.id);
          break;
        }
      }
    }
    return delivered;
  }

  /** Flight over but nobody available → into the waiting queue. */
  async function enqueue(letterId) {
    const lref = letters().doc(letterId);
    await db.runTransaction(async (tx) => {
      const s = await tx.get(lref);
      const L = s.data();
      if (!L || L.status !== 'flying') return;
      tx.update(lref, { status: 'waiting', waitingSince: FieldValue.serverTimestamp() });
      tx.set(waiting().doc(letterId), { lang: L.lang, senderUid: L.senderUid, createdAt: L.createdAt, enqueuedAt: FieldValue.serverTimestamp() });
    });
  }

  /** Every minute: letters whose flight just ended → deliver now, otherwise wait in the queue. */
  async function runDue(now) {
    const due = await letters().where('status', '==', 'flying').where('returnAt', '<=', Timestamp.fromMillis(now)).orderBy('returnAt').limit(60).get();
    const items = due.docs.map((d) => ({ id: d.id, senderUid: d.data().senderUid, lang: d.data().lang }));
    if (!items.length) return { due: 0, delivered: 0, queued: 0 };
    const delivered = await deliverBatch(items, now);
    let queued = 0;
    for (const it of items) {
      if (delivered.has(it.id)) continue;
      try {
        await enqueue(it.id);
        queued++;
      } catch (e) {
        logger.error('enqueue failed', { id: it.id, message: String(e && e.message) });
      }
    }
    return { due: items.length, delivered: delivered.size, queued };
  }

  /** Every 10 minutes: the whole queue, oldest first. Too-old letters expire. */
  async function runDrain(now) {
    const q = await waiting().orderBy('enqueuedAt').limit(80).get();
    const items = [];
    let expired = 0;
    for (const d of q.docs) {
      const w = d.data();
      if (now - (ms(w.createdAt) || now) > WAITING_MAX_MS) {
        await letters().doc(d.id).update({ status: 'expired' }).catch(() => {});
        await d.ref.delete().catch(() => {});
        expired++;
      } else {
        items.push({ id: d.id, senderUid: w.senderUid, lang: w.lang });
      }
    }
    const delivered = items.length ? await deliverBatch(items, now) : new Set();
    return { waiting: items.length, delivered: delivered.size, expired };
  }

  /**
   * An available person is looking at the app right now → give them the oldest waiting letter (no push: they are here).
   * Returns the letter id or null.
   */
  async function drainForUser(uid, lang, now) {
    const q = await waiting().where('lang', '==', lang).orderBy('enqueuedAt').limit(10).get();
    const mine = users().doc(uid);
    for (const w of q.docs) {
      if (w.data().senderUid === uid) continue;
      const res = await claim(letters().doc(w.id), mine, now);
      if (res.gone) {
        await w.ref.delete().catch(() => {}); // stale queue entry
        continue;
      }
      if (res.skip) return null; // this person can't receive right now (already got one today / not eligible)
      return w.id;
    }
    return null;
  }

  return { findReceivers, claim, notify, deliverBatch, enqueue, runDue, runDrain, drainForUser };
}

module.exports = { createDelivery };
