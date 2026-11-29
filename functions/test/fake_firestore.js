'use strict';
/** Tiny in-memory Firestore: just enough of the Admin API for post/delivery.js (where/orderBy/limit, transactions). */
class FakeTs {
  constructor(ms) { this._ms = ms; }
  toMillis() { return this._ms; }
}
const Timestamp = { fromMillis: (ms) => new FakeTs(ms) };
const FieldValue = {
  serverTimestamp: () => ({ __op: 'ts' }),
  delete: () => ({ __op: 'del' }),
  increment: (n) => ({ __op: 'inc', n }),
};
const val = (x) => (x instanceof FakeTs ? x._ms : x);

function createFakeDb(clock) {
  const data = new Map();
  const col = (name) => {
    if (!data.has(name)) data.set(name, new Map());
    return data.get(name);
  };
  let auto = 0;
  const apply = (base, patch) => {
    const out = { ...base };
    for (const [k, v] of Object.entries(patch)) {
      if (v && v.__op === 'ts') out[k] = new FakeTs(clock());
      else if (v && v.__op === 'del') delete out[k];
      else if (v && v.__op === 'inc') out[k] = (out[k] || 0) + v.n;
      else out[k] = v;
    }
    return out;
  };
  const snap = (c, id) => ({ id, exists: col(c).has(id), ref: docRef(c, id), data: () => col(c).get(id) });
  function docRef(c, id) {
    return {
      id,
      path: `${c}/${id}`,
      get: async () => snap(c, id),
      update: async (p) => {
        if (!col(c).has(id)) throw new Error(`NOT_FOUND ${c}/${id}`);
        col(c).set(id, apply(col(c).get(id), p));
      },
      set: async (p, o) => col(c).set(id, apply(o && o.merge ? col(c).get(id) || {} : {}, p)),
      delete: async () => { col(c).delete(id); },
    };
  }
  class Query {
    constructor(c, filters = [], order = null, lim = null) { this.c = c; this.filters = filters; this.order = order; this.lim = lim; }
    where(f, op, v) { return new Query(this.c, [...this.filters, { f, op, v: val(v) }], this.order, this.lim); }
    orderBy(f, dir = 'asc') { return new Query(this.c, this.filters, { f, dir }, this.lim); }
    limit(n) { return new Query(this.c, this.filters, this.order, n); }
    async get() {
      let rows = [...col(this.c).entries()].map(([id, d]) => ({ id, d }));
      for (const { f, op, v } of this.filters) {
        rows = rows.filter(({ d }) => {
          const x = val(d[f]);
          if (op === '==') return x === v;
          if (x === undefined || x === null) return false;
          if (op === '<=') return x <= v;
          if (op === '<') return x < v;
          if (op === '>=') return x >= v;
          if (op === '>') return x > v;
          throw new Error('op ' + op);
        });
      }
      if (this.order) {
        const { f, dir } = this.order;
        rows = rows.filter(({ d }) => d[f] !== undefined && d[f] !== null);
        rows.sort((a, b) => (val(a.d[f]) < val(b.d[f]) ? -1 : val(a.d[f]) > val(b.d[f]) ? 1 : 0) * (dir === 'desc' ? -1 : 1));
      }
      if (this.lim != null) rows = rows.slice(0, this.lim);
      const docs = rows.map((r) => snap(this.c, r.id));
      return { docs, empty: docs.length === 0, size: docs.length };
    }
  }
  const db = {
    collection: (c) => Object.assign(new Query(c), { doc: (id) => docRef(c, id || `auto${++auto}`) }),
    runTransaction: async (fn) => {
      const writes = [];
      const tx = {
        get: async (x) => x.get(),
        update: (ref, p) => writes.push(() => ref.update(p)),
        set: (ref, p, o) => writes.push(() => ref.set(p, o)),
        delete: (ref) => writes.push(() => ref.delete()),
      };
      const r = await fn(tx);
      for (const w of writes) await w();
      return r;
    },
    _raw: (c, id) => col(c).get(id),
    _ids: (c) => [...col(c).keys()],
  };
  return db;
}
module.exports = { createFakeDb, FieldValue, Timestamp, FakeTs };
