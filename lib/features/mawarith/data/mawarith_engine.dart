/// Inheritance (mawarith / faraid) engine: exact fractions, no floating point.
///
/// IMPORTANT: advisory tool only. Covers the common cases of the Sunni schools as codified in
/// Egyptian Law 77/1943 (fixed shares, residuary heirs, exclusion, 'awl, radd, the two 'Umariyyatan).
/// Rare / disputed situations are NOT computed: they return a [MawarithIssue] asking for a scholar.
/// It must be reviewed by a qualified scholar / competent authority before being published or relied on.
library;

/// Exact fraction (always reduced, positive denominator).
class Frac implements Comparable<Frac> {
  final int n;
  final int d;
  const Frac._(this.n, this.d);

  factory Frac(int n, [int d = 1]) {
    if (d < 0) {
      n = -n;
      d = -d;
    }
    final g = _gcd(n.abs(), d);
    if (g > 1) {
      n ~/= g;
      d ~/= g;
    }
    return Frac._(n, d);
  }

  static const zero = Frac._(0, 1);
  static const one = Frac._(1, 1);

  static int _gcd(int a, int b) {
    while (b != 0) {
      final t = a % b;
      a = b;
      b = t;
    }
    return a == 0 ? 1 : a;
  }

  Frac operator +(Frac o) => Frac(n * o.d + o.n * d, d * o.d);
  Frac operator -(Frac o) => Frac(n * o.d - o.n * d, d * o.d);
  Frac operator *(Frac o) => Frac(n * o.n, d * o.d);
  Frac operator /(Frac o) => Frac(n * o.d, d * o.n);
  bool operator >(Frac o) => compareTo(o) > 0;
  bool operator <(Frac o) => compareTo(o) < 0;

  @override
  int compareTo(Frac o) => (n * o.d).compareTo(o.n * d);

  @override
  bool operator ==(Object other) => other is Frac && other.n == n && other.d == d;

  @override
  int get hashCode => Object.hash(n, d);

  bool get isZero => n == 0;
  double get value => n / d;

  /// "1/6" or "1" or "0".
  @override
  String toString() => d == 1 ? '$n' : '$n/$d';
}

/// Every heir the calculator knows about.
enum Heir {
  husband,
  wife,
  father,
  grandfather, // paternal grandfather (father's father)
  mother,
  maternalGrandmother, // mother's mother
  paternalGrandmother, // father's mother
  son,
  daughter,
  grandson, // son's son
  granddaughter, // son's daughter
  fullBrother,
  fullSister,
  paternalBrother,
  paternalSister,
  maternalBrother,
  maternalSister,
  fullNephew, // full brother's son
  paternalNephew, // paternal brother's son
  fullUncle, // father's full brother
  paternalUncle, // father's paternal brother
  fullCousin, // full paternal uncle's son
  paternalCousin, // paternal paternal-uncle's son
}

/// Heirs that can only be one person.
const Set<Heir> kSingleHeirs = {
  Heir.husband,
  Heir.father,
  Heir.grandfather,
  Heir.mother,
  Heir.maternalGrandmother,
  Heir.paternalGrandmother,
};

enum ShareKind { fixed, residuary, fixedAndResiduary }

/// Why the engine refused to give numbers.
enum MawarithIssue { noHeirs, grandfatherWithSiblings, mushtarakah, spouseOnlyRemainder }

class HeirShare {
  final Heir heir;
  final int count;

  /// Total share of the whole estate for this group (after 'awl / radd).
  final Frac total;

  /// Fixed share before 'awl / radd (null for pure residuary heirs).
  final Frac? fixed;
  final ShareKind kind;

  const HeirShare(this.heir, this.count, this.total, this.fixed, this.kind);

  Frac get each => total / Frac(count);
}

class ExcludedHeir {
  final Heir heir;
  final int count;
  const ExcludedHeir(this.heir, this.count);
}

class MawarithResult {
  final MawarithIssue? issue;
  final List<HeirShare> shares;
  final List<ExcludedHeir> excluded;
  final bool awl;
  final int awlFrom; // common denominator before 'awl
  final int awlTo; // numerator after 'awl
  final bool radd;
  final bool umariyya;

  /// For [MawarithIssue.spouseOnlyRemainder]: the spouse's fixed share is still given in [shares].
  const MawarithResult({
    this.issue,
    this.shares = const [],
    this.excluded = const [],
    this.awl = false,
    this.awlFrom = 0,
    this.awlTo = 0,
    this.radd = false,
    this.umariyya = false,
  });
}

class MawarithEngine {
  MawarithEngine._();

  static int _lcm(int a, int b) => a ~/ Frac._gcd(a, b) * b;

  /// [counts] = number of heirs per kind. [maleDeceased]: true → wives allowed, false → husband allowed.
  static MawarithResult compute(Map<Heir, int> counts, {required bool maleDeceased}) {
    int g(Heir h) {
      var v = counts[h] ?? 0;
      if (v < 0) v = 0;
      if (kSingleHeirs.contains(h) && v > 1) v = 1;
      if (h == Heir.wife && v > 4) v = 4;
      if (h == Heir.husband && maleDeceased) v = 0;
      if (h == Heir.wife && !maleDeceased) v = 0;
      return v;
    }

    var any = 0;
    for (final h in Heir.values) {
      any += g(h);
    }
    if (any == 0) return const MawarithResult(issue: MawarithIssue.noHeirs);

    final s = g(Heir.son), d = g(Heir.daughter), gs = g(Heir.grandson), gd = g(Heir.granddaughter);
    final f = g(Heir.father), gf = g(Heir.grandfather), m = g(Heir.mother);
    final fb = g(Heir.fullBrother), fs = g(Heir.fullSister);
    final pb = g(Heir.paternalBrother), ps = g(Heir.paternalSister);
    final ub = g(Heir.maternalBrother), us = g(Heir.maternalSister);
    final fn = g(Heir.fullNephew), pn = g(Heir.paternalNephew);
    final fu = g(Heir.fullUncle), pu = g(Heir.paternalUncle);
    final fc = g(Heir.fullCousin), pc = g(Heir.paternalCousin);
    final hus = g(Heir.husband), wif = g(Heir.wife);

    final hasDesc = s + d + gs + gd > 0;
    final hasMale = s > 0 || gs > 0;
    final gfA = gf > 0 && f == 0;
    final blocked = hasMale || f > 0;

    // Grandfather together with full/paternal siblings: several scholarly opinions → not computed.
    if (gfA && !hasMale && (fb + fs + pb + ps) > 0) {
      return const MawarithResult(issue: MawarithIssue.grandfatherWithSiblings);
    }

    final gsA = gs > 0 && s == 0;
    final gdA = gd > 0 && s == 0 && (gs > 0 || d < 2);
    final sibsAll = fb + fs + pb + ps + ub + us;
    final fbA = fb > 0 && !blocked;
    final fsA = fs > 0 && !blocked;
    final fsMG = fsA && fb == 0 && (d > 0 || gd > 0); // full sisters as residuary with daughters
    final pbA = pb > 0 && !blocked && fb == 0 && !fsMG;
    final psA = ps > 0 && !blocked && fb == 0 && !fsMG && !(fs >= 2 && pb == 0);
    final psMG = psA && pb == 0 && fs == 0 && (d > 0 || gd > 0);
    final ubA = (ub + us) > 0 && !hasDesc && f == 0 && gf == 0;
    final mgmA = g(Heir.maternalGrandmother) > 0 && m == 0;
    final pgmA = g(Heir.paternalGrandmother) > 0 && m == 0 && f == 0;

    // Al-Mushtarakah / Al-Himariyyah (المسألة المشتركة):
    // Husband (1/2) + mother/grandmother (1/6) + 2+ maternal siblings (1/3) + 1+ full brothers
    // (with no descendants, father, or grandfather). Hanafi/Hanbali exclude full brothers while
    // Shafi'i/Maliki & Egyptian Law 77/1943 Art. 10 share the 1/3 equally → disputed, not computed.
    if (!hasDesc && f == 0 && gf == 0 && hus > 0 && (m > 0 || mgmA || pgmA) && (ub + us) >= 2 && fb > 0) {
      return const MawarithResult(issue: MawarithIssue.mushtarakah);
    }

    final base = hasMale || f > 0 || gf > 0;
    final sibM = fb > 0 || pb > 0;
    final sisA = fsMG || psMG;
    final free = !base && !sibM && !sisA;
    final fnA = fn > 0 && free;
    final pnA = pn > 0 && free && fn == 0;
    final fuA = fu > 0 && free && fn == 0 && pn == 0;
    final puA = pu > 0 && free && fn == 0 && pn == 0 && fu == 0;
    final fcA = fc > 0 && free && fn == 0 && pn == 0 && fu == 0 && pu == 0;
    final pcA = pc > 0 && free && fn == 0 && pn == 0 && fu == 0 && pu == 0 && fc == 0;

    // ---- fixed shares ----
    final fard = <Heir, Frac>{};
    if (hus > 0) fard[Heir.husband] = hasDesc ? Frac(1, 4) : Frac(1, 2);
    if (wif > 0) fard[Heir.wife] = hasDesc ? Frac(1, 8) : Frac(1, 4);
    if (f > 0 && hasDesc) fard[Heir.father] = Frac(1, 6);
    if (gfA && hasDesc) fard[Heir.grandfather] = Frac(1, 6);
    final spouse = (fard[Heir.husband] ?? Frac.zero) + (fard[Heir.wife] ?? Frac.zero);

    // The two 'Umariyyatan (العُمريتان / الغرّاوان) — Egyptian Law 77/1943 Art. 11 & Jamhur:
    // Applies when spouse + mother + father are present with no descendants (!hasDesc) and
    // fewer than 2 siblings (sibsAll < 2). Blocked heirs (e.g. a single sibling, grandfather,
    // grandmother, nephew, uncle, cousin) are excluded by father/mother and do NOT negate
    // 'Umariyyatan. Conversely, 2+ siblings of any kind (even though blocked by the father)
    // reduce the mother to 1/6 of the entire estate (hajb nuqsan), so 'Umariyyatan does not apply.
    final umar = m > 0 && f > 0 && (hus + wif) > 0 && !hasDesc && sibsAll < 2;
    if (m > 0) {
      if (umar) {
        fard[Heir.mother] = (Frac.one - spouse) / Frac(3);
      } else {
        fard[Heir.mother] = (hasDesc || sibsAll >= 2) ? Frac(1, 6) : Frac(1, 3);
      }
    }
    final gmN = (mgmA ? 1 : 0) + (pgmA ? 1 : 0);
    if (mgmA) fard[Heir.maternalGrandmother] = Frac(1, 6) / Frac(gmN);
    if (pgmA) fard[Heir.paternalGrandmother] = Frac(1, 6) / Frac(gmN);
    if (s == 0 && d > 0) fard[Heir.daughter] = d == 1 ? Frac(1, 2) : Frac(2, 3);
    if (gdA && gs == 0) {
      if (d == 0) {
        fard[Heir.granddaughter] = gd == 1 ? Frac(1, 2) : Frac(2, 3);
      } else if (d == 1) {
        fard[Heir.granddaughter] = Frac(1, 6);
      }
    }
    if (fsA && fb == 0 && !fsMG) fard[Heir.fullSister] = fs == 1 ? Frac(1, 2) : Frac(2, 3);
    if (psA && pb == 0 && !psMG) {
      fard[Heir.paternalSister] = fs > 0 ? Frac(1, 6) : (ps == 1 ? Frac(1, 2) : Frac(2, 3));
    }
    if (ubA) {
      final n = ub + us;
      final t = n == 1 ? Frac(1, 6) : Frac(1, 3);
      if (ub > 0) fard[Heir.maternalBrother] = t * Frac(ub) / Frac(n);
      if (us > 0) fard[Heir.maternalSister] = t * Frac(us) / Frac(n);
    }

    var tot = Frac.zero;
    for (final v in fard.values) {
      tot = tot + v;
    }

    final out = <Heir, Frac>{};
    final residuaryKeys = <Heir>{};
    var awl = false, radd = false;
    var awlFrom = 0, awlTo = 0;

    if (tot > Frac.one) {
      awl = true;
      var den = 1;
      for (final v in fard.values) {
        den = _lcm(den, v.d);
      }
      awlFrom = den;
      awlTo = (tot * Frac(den)).n;
      fard.forEach((k, v) => out[k] = v / tot);
    } else {
      out.addAll(fard);
      final r = Frac.one - tot;
      if (!r.isZero) {
        void split(List<MapEntry<Heir, int>> parts) {
          var u = 0;
          for (final p in parts) {
            u += p.value;
          }
          for (final p in parts) {
            out[p.key] = (out[p.key] ?? Frac.zero) + r * Frac(p.value, u);
            residuaryKeys.add(p.key);
          }
        }

        if (s > 0) {
          split([MapEntry(Heir.son, 2 * s), if (d > 0) MapEntry(Heir.daughter, d)]);
        } else if (gsA) {
          split([MapEntry(Heir.grandson, 2 * gs), if (gd > 0) MapEntry(Heir.granddaughter, gd)]);
        } else if (f > 0) {
          split([MapEntry(Heir.father, 1)]);
        } else if (gfA) {
          split([MapEntry(Heir.grandfather, 1)]);
        } else if (fbA) {
          split([MapEntry(Heir.fullBrother, 2 * fb), if (fsA && fs > 0) MapEntry(Heir.fullSister, fs)]);
        } else if (fsMG) {
          split([MapEntry(Heir.fullSister, 1)]);
        } else if (pbA) {
          split([MapEntry(Heir.paternalBrother, 2 * pb), if (psA && ps > 0) MapEntry(Heir.paternalSister, ps)]);
        } else if (psMG) {
          split([MapEntry(Heir.paternalSister, 1)]);
        } else if (fnA) {
          split([MapEntry(Heir.fullNephew, 1)]);
        } else if (pnA) {
          split([MapEntry(Heir.paternalNephew, 1)]);
        } else if (fuA) {
          split([MapEntry(Heir.fullUncle, 1)]);
        } else if (puA) {
          split([MapEntry(Heir.paternalUncle, 1)]);
        } else if (fcA) {
          split([MapEntry(Heir.fullCousin, 1)]);
        } else if (pcA) {
          split([MapEntry(Heir.paternalCousin, 1)]);
        } else {
          // no residuary heir → radd (return) to fixed-share heirs except spouses (Law 77/1943 Art. 30)
          final rec = <Heir, Frac>{};
          fard.forEach((k, v) {
            if (k != Heir.husband && k != Heir.wife) rec[k] = v;
          });
          if (rec.isEmpty) {
            final only = <HeirShare>[];
            fard.forEach((k, v) => only.add(HeirShare(k, g(k), v, v, ShareKind.fixed)));
            return MawarithResult(issue: MawarithIssue.spouseOnlyRemainder, shares: only);
          }
          var fo = Frac.zero;
          for (final v in rec.values) {
            fo = fo + v;
          }
          radd = true;
          rec.forEach((k, v) => out[k] = v / fo * (Frac.one - spouse));
        }
      }
    }

    // ---- build result in a stable display order ----
    final shares = <HeirShare>[];
    final excluded = <ExcludedHeir>[];
    for (final h in Heir.values) {
      final c = g(h);
      if (c == 0) continue;
      final t = out[h];
      if (t == null || t.isZero) {
        excluded.add(ExcludedHeir(h, c));
        continue;
      }
      final fx = fard[h];
      final kind = fx == null
          ? ShareKind.residuary
          : (residuaryKeys.contains(h) ? ShareKind.fixedAndResiduary : ShareKind.fixed);
      shares.add(HeirShare(h, c, t, fx, kind));
    }
    return MawarithResult(
      shares: shares,
      excluded: excluded,
      awl: awl,
      awlFrom: awlFrom,
      awlTo: awlTo,
      radd: radd,
      umariyya: umar,
    );
  }
}
