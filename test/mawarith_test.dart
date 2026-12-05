import 'package:boshra/features/mawarith/data/mawarith_engine.dart';
import 'package:boshra/features/mawarith/data/mawarith_i18n.dart';
import 'package:flutter_test/flutter_test.dart';

Frac _shareOf(MawarithResult r, Heir h) {
  final matches = r.shares.where((s) => s.heir == h);
  expect(matches, isNotEmpty, reason: 'Expected $h in shares');
  return matches.first.total;
}

bool _isExcluded(MawarithResult r, Heir h) => r.excluded.any((e) => e.heir == h);

void _expectSumsToOne(MawarithResult r) {
  expect(r.issue, isNull);
  var sum = Frac.zero;
  for (final s in r.shares) {
    sum = sum + s.total;
  }
  expect(sum, equals(Frac.one), reason: 'All shares must sum exactly to 1');
}

void main() {
  group('Frac exact arithmetic', () {
    test('1. reduces fractions and normalizes negative denominator', () {
      expect(Frac(6, 12), equals(Frac(1, 2)));
      expect(Frac(2, -4), equals(Frac(-1, 2)));
      expect(Frac(0, 5), equals(Frac.zero));
    });

    test('2. supports +, -, *, / accurately', () {
      expect(Frac(1, 6) + Frac(1, 3), equals(Frac(1, 2)));
      expect(Frac(1, 1) - Frac(1, 4), equals(Frac(3, 4)));
      expect(Frac(2, 3) * Frac(3, 4), equals(Frac(1, 2)));
      expect(Frac(3, 4) / Frac(3, 1), equals(Frac(1, 4)));
    });
  });

  group('Umariyyatan (العُمريتان) — Core & Blocked Heirs', () {
    test('3. Case 1: Husband + Mother + Father', () {
      final r = MawarithEngine.compute(
        {Heir.husband: 1, Heir.mother: 1, Heir.father: 1},
        maleDeceased: false,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isTrue);
      expect(_shareOf(r, Heir.husband), equals(Frac(1, 2)));
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 6)));
      expect(_shareOf(r, Heir.father), equals(Frac(1, 3)));
    });

    test('4. Case 2: Wife + Mother + Father', () {
      final r = MawarithEngine.compute(
        {Heir.wife: 1, Heir.mother: 1, Heir.father: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isTrue);
      expect(_shareOf(r, Heir.wife), equals(Frac(1, 4)));
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 4)));
      expect(_shareOf(r, Heir.father), equals(Frac(1, 2)));
    });

    test('5. Case 2 with 3 wives + Mother + Father', () {
      final r = MawarithEngine.compute(
        {Heir.wife: 3, Heir.mother: 1, Heir.father: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isTrue);
      expect(_shareOf(r, Heir.wife), equals(Frac(1, 4)));
      expect(r.shares.firstWhere((s) => s.heir == Heir.wife).each, equals(Frac(1, 12)));
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 4)));
      expect(_shareOf(r, Heir.father), equals(Frac(1, 2)));
    });

    test('6. Case 1 + 1 full brother (blocked by father) remains Umariyyatan', () {
      final r = MawarithEngine.compute(
        {Heir.husband: 1, Heir.mother: 1, Heir.father: 1, Heir.fullBrother: 1},
        maleDeceased: false,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isTrue);
      expect(_shareOf(r, Heir.husband), equals(Frac(1, 2)));
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 6)));
      expect(_shareOf(r, Heir.father), equals(Frac(1, 3)));
      expect(_isExcluded(r, Heir.fullBrother), isTrue);
    });

    test('7. Case 2 + 1 full brother (blocked by father) remains Umariyyatan', () {
      final r = MawarithEngine.compute(
        {Heir.wife: 1, Heir.mother: 1, Heir.father: 1, Heir.fullBrother: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isTrue);
      expect(_shareOf(r, Heir.wife), equals(Frac(1, 4)));
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 4)));
      expect(_shareOf(r, Heir.father), equals(Frac(1, 2)));
      expect(_isExcluded(r, Heir.fullBrother), isTrue);
    });

    test('8. Case 2 + 1 paternal sister (blocked) remains Umariyyatan', () {
      final r = MawarithEngine.compute(
        {Heir.wife: 1, Heir.mother: 1, Heir.father: 1, Heir.paternalSister: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isTrue);
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 4)));
      expect(_isExcluded(r, Heir.paternalSister), isTrue);
    });

    test('9. Case 2 + 1 maternal brother (blocked) remains Umariyyatan', () {
      final r = MawarithEngine.compute(
        {Heir.wife: 1, Heir.mother: 1, Heir.father: 1, Heir.maternalBrother: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isTrue);
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 4)));
      expect(_isExcluded(r, Heir.maternalBrother), isTrue);
    });

    test('10. Case 2 + grandfather (blocked by father) remains Umariyyatan', () {
      final r = MawarithEngine.compute(
        {Heir.wife: 1, Heir.mother: 1, Heir.father: 1, Heir.grandfather: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isTrue);
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 4)));
      expect(_shareOf(r, Heir.father), equals(Frac(1, 2)));
      expect(_isExcluded(r, Heir.grandfather), isTrue);
    });

    test('11. Case 2 + full uncle (blocked by father) remains Umariyyatan', () {
      final r = MawarithEngine.compute(
        {Heir.wife: 1, Heir.mother: 1, Heir.father: 1, Heir.fullUncle: 2},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isTrue);
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 4)));
      expect(_isExcluded(r, Heir.fullUncle), isTrue);
    });

    test('12. Case 2 + maternal & paternal grandmothers (blocked) remains Umariyyatan', () {
      final r = MawarithEngine.compute(
        {
          Heir.wife: 1,
          Heir.mother: 1,
          Heir.father: 1,
          Heir.maternalGrandmother: 1,
          Heir.paternalGrandmother: 1,
        },
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isTrue);
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 4)));
      expect(_isExcluded(r, Heir.maternalGrandmother), isTrue);
      expect(_isExcluded(r, Heir.paternalGrandmother), isTrue);
    });

    test('13. Case 1 + multiple blocked heirs (grandfather + uncle + nephew + cousin + 1 sister)', () {
      final r = MawarithEngine.compute(
        {
          Heir.husband: 1,
          Heir.mother: 1,
          Heir.father: 1,
          Heir.grandfather: 1,
          Heir.fullUncle: 1,
          Heir.fullNephew: 1,
          Heir.fullCousin: 1,
          Heir.fullSister: 1,
        },
        maleDeceased: false,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isTrue);
      expect(_shareOf(r, Heir.husband), equals(Frac(1, 2)));
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 6)));
      expect(_shareOf(r, Heir.father), equals(Frac(1, 3)));
      expect(r.excluded.length, equals(5));
    });

    test('14. Case 2 + 2 full brothers (blocked, but reduce mother to 1/6 — NOT Umariyyatan)', () {
      final r = MawarithEngine.compute(
        {Heir.wife: 1, Heir.mother: 1, Heir.father: 1, Heir.fullBrother: 2},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isFalse);
      expect(_shareOf(r, Heir.wife), equals(Frac(1, 4)));
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 6)));
      expect(_shareOf(r, Heir.father), equals(Frac(7, 12)));
      expect(_isExcluded(r, Heir.fullBrother), isTrue);
    });

    test('15. Case 2 + 1 full brother + 1 maternal sister (2 mixed siblings reduce mother to 1/6)', () {
      final r = MawarithEngine.compute(
        {Heir.wife: 1, Heir.mother: 1, Heir.father: 1, Heir.fullBrother: 1, Heir.maternalSister: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isFalse);
      expect(_shareOf(r, Heir.wife), equals(Frac(1, 4)));
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 6)));
      expect(_shareOf(r, Heir.father), equals(Frac(7, 12)));
    });

    test('16. Case 1 + 2 maternal sisters (reduce mother to 1/6 — NOT Umariyyatan)', () {
      final r = MawarithEngine.compute(
        {Heir.husband: 1, Heir.mother: 1, Heir.father: 1, Heir.maternalSister: 2},
        maleDeceased: false,
      );
      _expectSumsToOne(r);
      expect(r.umariyya, isFalse);
      expect(_shareOf(r, Heir.husband), equals(Frac(1, 2)));
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 6)));
      expect(_shareOf(r, Heir.father), equals(Frac(1, 3)));
    });
  });

  group('Spouses & Input Sanitization', () {
    test('17. Husband ignored when deceased is male', () {
      final r = MawarithEngine.compute({Heir.husband: 1, Heir.son: 1}, maleDeceased: true);
      _expectSumsToOne(r);
      expect(r.shares.length, equals(1));
      expect(_shareOf(r, Heir.son), equals(Frac.one));
    });

    test('18. Wife ignored when deceased is female', () {
      final r = MawarithEngine.compute({Heir.wife: 1, Heir.son: 1}, maleDeceased: false);
      _expectSumsToOne(r);
      expect(r.shares.length, equals(1));
      expect(_shareOf(r, Heir.son), equals(Frac.one));
    });

    test('19. Wives capped at maximum 4', () {
      final r = MawarithEngine.compute({Heir.wife: 6, Heir.son: 1}, maleDeceased: true);
      _expectSumsToOne(r);
      final wifeShare = r.shares.firstWhere((s) => s.heir == Heir.wife);
      expect(wifeShare.count, equals(4));
      expect(wifeShare.total, equals(Frac(1, 8)));
      expect(wifeShare.each, equals(Frac(1, 32)));
    });

    test('20. Husband takes 1/4 with descendant', () {
      final r = MawarithEngine.compute({Heir.husband: 1, Heir.son: 1}, maleDeceased: false);
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.husband), equals(Frac(1, 4)));
      expect(_shareOf(r, Heir.son), equals(Frac(3, 4)));
    });

    test('21. Wife takes 1/8 with descendant', () {
      final r = MawarithEngine.compute({Heir.wife: 1, Heir.son: 1}, maleDeceased: true);
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.wife), equals(Frac(1, 8)));
      expect(_shareOf(r, Heir.son), equals(Frac(7, 8)));
    });
  });

  group('Descendants (Sons, Daughters, Grandsons, Granddaughters)', () {
    test('22. 1 son + 1 daughter: 2:1 ratio', () {
      final r = MawarithEngine.compute({Heir.son: 1, Heir.daughter: 1}, maleDeceased: true);
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.son), equals(Frac(2, 3)));
      expect(_shareOf(r, Heir.daughter), equals(Frac(1, 3)));
    });

    test('23. 2 sons + 3 daughters: 4/7 and 3/7', () {
      final r = MawarithEngine.compute({Heir.son: 2, Heir.daughter: 3}, maleDeceased: true);
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.son), equals(Frac(4, 7)));
      expect(_shareOf(r, Heir.daughter), equals(Frac(3, 7)));
    });

    test('24. Son blocks grandson and granddaughter', () {
      final r = MawarithEngine.compute(
        {Heir.son: 1, Heir.grandson: 2, Heir.granddaughter: 2},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.son), equals(Frac.one));
      expect(_isExcluded(r, Heir.grandson), isTrue);
      expect(_isExcluded(r, Heir.granddaughter), isTrue);
    });

    test('25. 1 daughter + 1 granddaughter + full uncle: 1/2, 1/6, 1/3', () {
      final r = MawarithEngine.compute(
        {Heir.daughter: 1, Heir.granddaughter: 1, Heir.fullUncle: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.daughter), equals(Frac(1, 2)));
      expect(_shareOf(r, Heir.granddaughter), equals(Frac(1, 6)));
      expect(_shareOf(r, Heir.fullUncle), equals(Frac(1, 3)));
    });

    test('26. 2 daughters block granddaughter (no grandson)', () {
      final r = MawarithEngine.compute(
        {Heir.daughter: 2, Heir.granddaughter: 1, Heir.fullBrother: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.daughter), equals(Frac(2, 3)));
      expect(_isExcluded(r, Heir.granddaughter), isTrue);
      expect(_shareOf(r, Heir.fullBrother), equals(Frac(1, 3)));
    });

    test('27. 2 daughters + granddaughter + lucky grandson (الابن المبارك)', () {
      final r = MawarithEngine.compute(
        {Heir.daughter: 2, Heir.granddaughter: 1, Heir.grandson: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.daughter), equals(Frac(2, 3)));
      expect(_shareOf(r, Heir.grandson), equals(Frac(2, 9)));
      expect(_shareOf(r, Heir.granddaughter), equals(Frac(1, 9)));
    });

    test('28. Granddaughter alone (no son/daughter/grandson) gets 1/2 + radd = 1', () {
      final r = MawarithEngine.compute({Heir.granddaughter: 1}, maleDeceased: true);
      _expectSumsToOne(r);
      expect(r.radd, isTrue);
      expect(_shareOf(r, Heir.granddaughter), equals(Frac.one));
    });
  });

  group('Parents & Grandparents', () {
    test('29. Father + Mother + Son: 1/6, 1/6, 2/3', () {
      final r = MawarithEngine.compute(
        {Heir.father: 1, Heir.mother: 1, Heir.son: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.father), equals(Frac(1, 6)));
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 6)));
      expect(_shareOf(r, Heir.son), equals(Frac(2, 3)));
    });

    test('30. Father + Daughter: Father gets 1/6 fixed + 1/3 residuary = 1/2', () {
      final r = MawarithEngine.compute({Heir.father: 1, Heir.daughter: 1}, maleDeceased: true);
      _expectSumsToOne(r);
      final fatherShare = r.shares.firstWhere((s) => s.heir == Heir.father);
      expect(fatherShare.kind, equals(ShareKind.fixedAndResiduary));
      expect(fatherShare.total, equals(Frac(1, 2)));
      expect(_shareOf(r, Heir.daughter), equals(Frac(1, 2)));
    });

    test('31. Father + Mother (no spouse, no descendants, <2 siblings): Mother 1/3, Father 2/3', () {
      final r = MawarithEngine.compute({Heir.father: 1, Heir.mother: 1}, maleDeceased: true);
      _expectSumsToOne(r);
      expect(r.umariyya, isFalse);
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 3)));
      expect(_shareOf(r, Heir.father), equals(Frac(2, 3)));
    });

    test('32. Grandfather replaces father when father absent (Grandfather + Daughter)', () {
      final r = MawarithEngine.compute({Heir.grandfather: 1, Heir.daughter: 1}, maleDeceased: true);
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.daughter), equals(Frac(1, 2)));
      expect(_shareOf(r, Heir.grandfather), equals(Frac(1, 2)));
    });

    test('33. Mother blocks both maternal and paternal grandmothers', () {
      final r = MawarithEngine.compute(
        {Heir.mother: 1, Heir.maternalGrandmother: 1, Heir.paternalGrandmother: 1, Heir.fullUncle: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 3)));
      expect(_isExcluded(r, Heir.maternalGrandmother), isTrue);
      expect(_isExcluded(r, Heir.paternalGrandmother), isTrue);
      expect(_shareOf(r, Heir.fullUncle), equals(Frac(2, 3)));
    });

    test('34. Father blocks paternal grandmother but NOT maternal grandmother', () {
      final r = MawarithEngine.compute(
        {Heir.father: 1, Heir.maternalGrandmother: 1, Heir.paternalGrandmother: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.maternalGrandmother), equals(Frac(1, 6)));
      expect(_isExcluded(r, Heir.paternalGrandmother), isTrue);
      expect(_shareOf(r, Heir.father), equals(Frac(5, 6)));
    });

    test('35. Both grandmothers share 1/6 equally (1/12 each) when mother & father absent', () {
      final r = MawarithEngine.compute(
        {Heir.maternalGrandmother: 1, Heir.paternalGrandmother: 1, Heir.son: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.maternalGrandmother), equals(Frac(1, 12)));
      expect(_shareOf(r, Heir.paternalGrandmother), equals(Frac(1, 12)));
      expect(_shareOf(r, Heir.son), equals(Frac(5, 6)));
    });
  });

  group('Siblings (Full, Paternal, Maternal)', () {
    test('36. Full brother + Full sister (no parents/descendants): 2:1', () {
      final r = MawarithEngine.compute({Heir.fullBrother: 1, Heir.fullSister: 1}, maleDeceased: true);
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.fullBrother), equals(Frac(2, 3)));
      expect(_shareOf(r, Heir.fullSister), equals(Frac(1, 3)));
    });

    test('37. Full sister residuary with daughter (مع الغير) blocks paternal brother', () {
      final r = MawarithEngine.compute(
        {Heir.daughter: 1, Heir.fullSister: 1, Heir.paternalBrother: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.daughter), equals(Frac(1, 2)));
      expect(_shareOf(r, Heir.fullSister), equals(Frac(1, 2)));
      expect(_isExcluded(r, Heir.paternalBrother), isTrue);
    });

    test('38. 1 full sister + 1 paternal sister + full uncle: 1/2, 1/6, 1/3', () {
      final r = MawarithEngine.compute(
        {Heir.fullSister: 1, Heir.paternalSister: 1, Heir.fullUncle: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.fullSister), equals(Frac(1, 2)));
      expect(_shareOf(r, Heir.paternalSister), equals(Frac(1, 6)));
      expect(_shareOf(r, Heir.fullUncle), equals(Frac(1, 3)));
    });

    test('39. 2 full sisters block paternal sister (no paternal brother)', () {
      final r = MawarithEngine.compute(
        {Heir.fullSister: 2, Heir.paternalSister: 1, Heir.fullUncle: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.fullSister), equals(Frac(2, 3)));
      expect(_isExcluded(r, Heir.paternalSister), isTrue);
      expect(_shareOf(r, Heir.fullUncle), equals(Frac(1, 3)));
    });

    test('40. 2 full sisters + paternal sister + paternal brother (residuary together)', () {
      final r = MawarithEngine.compute(
        {Heir.fullSister: 2, Heir.paternalSister: 1, Heir.paternalBrother: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.fullSister), equals(Frac(2, 3)));
      expect(_shareOf(r, Heir.paternalBrother), equals(Frac(2, 9)));
      expect(_shareOf(r, Heir.paternalSister), equals(Frac(1, 9)));
    });

    test('41. Single maternal brother gets 1/6; full uncle gets 5/6', () {
      final r = MawarithEngine.compute({Heir.maternalBrother: 1, Heir.fullUncle: 1}, maleDeceased: true);
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.maternalBrother), equals(Frac(1, 6)));
      expect(_shareOf(r, Heir.fullUncle), equals(Frac(5, 6)));
    });

    test('42. 1 maternal brother + 2 maternal sisters share 1/3 equally (1/9 each)', () {
      final r = MawarithEngine.compute(
        {Heir.maternalBrother: 1, Heir.maternalSister: 2, Heir.fullUncle: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.maternalBrother), equals(Frac(1, 9)));
      expect(_shareOf(r, Heir.maternalSister), equals(Frac(2, 9)));
      expect(_shareOf(r, Heir.fullUncle), equals(Frac(2, 3)));
    });

    test('43. Maternal siblings blocked by daughter (female descendant)', () {
      final r = MawarithEngine.compute(
        {Heir.daughter: 1, Heir.maternalBrother: 2, Heir.fullUncle: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_isExcluded(r, Heir.maternalBrother), isTrue);
      expect(_shareOf(r, Heir.daughter), equals(Frac(1, 2)));
      expect(_shareOf(r, Heir.fullUncle), equals(Frac(1, 2)));
    });

    test('44. Maternal siblings blocked by grandfather', () {
      final r = MawarithEngine.compute(
        {Heir.grandfather: 1, Heir.maternalSister: 2},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_isExcluded(r, Heir.maternalSister), isTrue);
      expect(_shareOf(r, Heir.grandfather), equals(Frac.one));
    });
  });

  group('Far Residuary Chain (Nephews, Uncles, Cousins)', () {
    test('45. Full nephew blocks paternal nephew and uncles', () {
      final r = MawarithEngine.compute(
        {Heir.fullNephew: 1, Heir.paternalNephew: 1, Heir.fullUncle: 1, Heir.fullCousin: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.fullNephew), equals(Frac.one));
      expect(_isExcluded(r, Heir.paternalNephew), isTrue);
      expect(_isExcluded(r, Heir.fullUncle), isTrue);
      expect(_isExcluded(r, Heir.fullCousin), isTrue);
    });

    test('46. Paternal uncle blocks full cousin and paternal cousin', () {
      final r = MawarithEngine.compute(
        {Heir.paternalUncle: 1, Heir.fullCousin: 1, Heir.paternalCousin: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.paternalUncle), equals(Frac.one));
      expect(_isExcluded(r, Heir.fullCousin), isTrue);
      expect(_isExcluded(r, Heir.paternalCousin), isTrue);
    });

    test('47. Full cousin blocks paternal cousin', () {
      final r = MawarithEngine.compute({Heir.fullCousin: 2, Heir.paternalCousin: 1}, maleDeceased: true);
      _expectSumsToOne(r);
      expect(_shareOf(r, Heir.fullCousin), equals(Frac.one));
      expect(_isExcluded(r, Heir.paternalCousin), isTrue);
    });
  });

  group('Awl (العول) & Radd (الرد)', () {
    test('48. Awl 6 → 7: Husband (1/2) + 2 Full Sisters (2/3)', () {
      final r = MawarithEngine.compute({Heir.husband: 1, Heir.fullSister: 2}, maleDeceased: false);
      _expectSumsToOne(r);
      expect(r.awl, isTrue);
      expect(r.awlFrom, equals(6));
      expect(r.awlTo, equals(7));
      expect(_shareOf(r, Heir.husband), equals(Frac(3, 7)));
      expect(_shareOf(r, Heir.fullSister), equals(Frac(4, 7)));
    });

    test('49. Awl 6 → 10 (أم الفروخ): Husband + Mother + 2 Full Sisters + 2 Maternal Sisters', () {
      final r = MawarithEngine.compute(
        {Heir.husband: 1, Heir.mother: 1, Heir.fullSister: 2, Heir.maternalSister: 2},
        maleDeceased: false,
      );
      _expectSumsToOne(r);
      expect(r.awl, isTrue);
      expect(r.awlFrom, equals(6));
      expect(r.awlTo, equals(10));
      expect(_shareOf(r, Heir.husband), equals(Frac(3, 10)));
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 10)));
      expect(_shareOf(r, Heir.fullSister), equals(Frac(4, 10)));
      expect(_shareOf(r, Heir.maternalSister), equals(Frac(2, 10)));
    });

    test('50. Awl 24 → 27 (المنبرية): Wife + 2 Daughters + Father + Mother', () {
      final r = MawarithEngine.compute(
        {Heir.wife: 1, Heir.daughter: 2, Heir.father: 1, Heir.mother: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(r.awl, isTrue);
      expect(r.awlFrom, equals(24));
      expect(r.awlTo, equals(27));
      expect(_shareOf(r, Heir.wife), equals(Frac(3, 27)));
      expect(_shareOf(r, Heir.daughter), equals(Frac(16, 27)));
      expect(_shareOf(r, Heir.father), equals(Frac(4, 27)));
      expect(_shareOf(r, Heir.mother), equals(Frac(4, 27)));
    });

    test('51. Radd without spouse: Mother (1/6) + Daughter (1/2) → 1/4 and 3/4', () {
      final r = MawarithEngine.compute({Heir.mother: 1, Heir.daughter: 1}, maleDeceased: true);
      _expectSumsToOne(r);
      expect(r.radd, isTrue);
      expect(_shareOf(r, Heir.mother), equals(Frac(1, 4)));
      expect(_shareOf(r, Heir.daughter), equals(Frac(3, 4)));
    });

    test('52. Radd with spouse (excluded from radd): Wife (1/8) + Mother + Daughter', () {
      final r = MawarithEngine.compute(
        {Heir.wife: 1, Heir.mother: 1, Heir.daughter: 1},
        maleDeceased: true,
      );
      _expectSumsToOne(r);
      expect(r.radd, isTrue);
      expect(_shareOf(r, Heir.wife), equals(Frac(1, 8)));
      expect(_shareOf(r, Heir.mother), equals(Frac(7, 32)));
      expect(_shareOf(r, Heir.daughter), equals(Frac(21, 32)));
    });
  });

  group('Unsupported / Disputed Cases & Scholar Review Guard', () {
    test('53. Empty input returns MawarithIssue.noHeirs', () {
      final r = MawarithEngine.compute(const {}, maleDeceased: true);
      expect(r.issue, equals(MawarithIssue.noHeirs));
    });

    test('54. Grandfather + Full Brother returns MawarithIssue.grandfatherWithSiblings', () {
      final r = MawarithEngine.compute({Heir.grandfather: 1, Heir.fullBrother: 1}, maleDeceased: true);
      expect(r.issue, equals(MawarithIssue.grandfatherWithSiblings));
    });

    test('55. Al-Mushtarakah (Husband + Mother + 2 Maternal Brothers + 1 Full Brother) returns MawarithIssue.mushtarakah', () {
      final r = MawarithEngine.compute(
        {Heir.husband: 1, Heir.mother: 1, Heir.maternalBrother: 2, Heir.fullBrother: 1},
        maleDeceased: false,
      );
      expect(r.issue, equals(MawarithIssue.mushtarakah));
    });

    test('56. Al-Mushtarakah with Grandmother instead of Mother also returns MawarithIssue.mushtarakah', () {
      final r = MawarithEngine.compute(
        {Heir.husband: 1, Heir.maternalGrandmother: 1, Heir.maternalSister: 2, Heir.fullBrother: 1, Heir.fullSister: 1},
        maleDeceased: false,
      );
      expect(r.issue, equals(MawarithIssue.mushtarakah));
    });

    test('57. Spouse alone returns MawarithIssue.spouseOnlyRemainder with fixed share', () {
      final r = MawarithEngine.compute({Heir.wife: 1}, maleDeceased: true);
      expect(r.issue, equals(MawarithIssue.spouseOnlyRemainder));
      expect(_shareOf(r, Heir.wife), equals(Frac(1, 4)));
    });

    test('58. kMawarithScholarReviewed remains false until certified by a qualified scholar', () {
      expect(kMawarithScholarReviewed, isFalse);
    });
  });
}
