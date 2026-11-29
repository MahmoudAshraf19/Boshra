import 'dart:math' as math;

import '../data/hijra_content.dart';
import 'h3_env.dart';
import 'h3_kit.dart';
import 'h3_math.dart';
import 'h3_mesh.dart';
import 'station.dart';

/// Station 0 — "The night of departure": a narrow lane of low stone and mud-brick houses in a valley
/// ringed by dark mountains, torches burning near the end of the lane. Only land, buildings and fire:
/// no people and no animals are drawn (and the Kaaba is not depicted). The place is imagined.
class MakkahStation extends HijraStation {
  const MakkahStation();

  static const double end = 178.0;
  static const double houseZ = 196.0; // the closed house at the end of the lane

  @override
  String get id => 'makkah';
  @override
  String get titleAr => 'مكة المكرمة';
  @override
  String get titleEn => 'Makkah';
  @override
  String get subtitleAr => 'ليلة الخروج';
  @override
  String get subtitleEn => 'The night of departure';

  @override
  SceneEnv get env => SceneEnv.nightEnv;

  @override
  double get walkEnd => end;

  @override
  String? get nextId => 'thawr';

  @override
  AudioZone audioZone(double d) => AudioZone.nightOpen;

  @override
  double walkSpeed(double d) {
    // a hush as the torches come into view
    final slow = smooth(120, 150, d);
    final v = lerpD(1.6, 1.15, slow);
    return d > end - 26 ? lerpD(v, 0.8, smooth(end - 26, end - 4, d)) : v;
  }

  // ------------------------------------------------------------ the lane

  static double pathX(double z) => 3.0 * math.sin(z * 0.03) + 1.5 * math.sin(z * 0.08 + 1.0);

  /// Torch posts near the end of the lane (x, z).
  static final List<List<double>> torches = _makeTorches();

  static List<List<double>> _makeTorches() {
    final out = <List<double>>[];
    for (var z = 150.0; z <= 176.0; z += 6.5) {
      out.add(<double>[pathX(z) - 3.6, z]);
      out.add(<double>[pathX(z) + 3.7, z + 2.0]);
    }
    out.add(<double>[pathX(186) - 1.6, 186.0]);
    out.add(<double>[pathX(186) + 1.6, 186.0]);
    return out;
  }

  /// 0..1 how strongly the torches light a point.
  static double _torchLight(double x, double z) {
    var best = 0.0;
    for (final t in torches) {
      final dx = x - t[0], dz = z - t[1];
      final d2 = dx * dx + dz * dz;
      if (d2 < 64.0) {
        final w = 1 - math.sqrt(d2) / 8.0;
        if (w * w > best) best = w * w;
      }
    }
    return best;
  }

  static double height(double x, double z) {
    final adx = (x - pathX(z)).abs();
    final base = 0.01 * z;
    final big = (fbm(x * 0.025 + 3, z * 0.025, 141, 4) - 0.5) * 2;
    final side = math.max(0.0, adx - 34.0);
    var rise = 0.9 * math.pow(side, 1.12).toDouble() + big * 6.0 * smooth(20, 60, adx);
    if (rise < 0) rise = 0;
    final micro = (noise2(x * 0.7, z * 0.7, 142) - 0.5) * 0.12 + (noise2(x * 2.6, z * 2.6, 143) - 0.5) * 0.05;
    return base + rise + micro;
  }

  static void _groundColor(double x, double z, double h, double slopeV, List<double> out) {
    final adx = (x - pathX(z)).abs();
    final n1 = noise2(x * 0.4, z * 0.4, 151);
    final n2 = noise2(x * 1.7, z * 1.7, 152);
    final n3 = noise2(x * 6.5, z * 6.5, 153);
    final rocky = smooth(0.08, 0.34, slopeV + (n1 - 0.5) * 0.3);
    var r = 0.66 * (1 - rocky) + 0.30 * rocky;
    var g = 0.55 * (1 - rocky) + 0.22 * rocky;
    var b = 0.40 * (1 - rocky) + 0.17 * rocky;
    final k = (0.80 + 0.40 * n2) * (0.86 + 0.28 * n3);
    r *= k;
    g *= k;
    b *= k;
    // beaten earth of the lane
    final t = (1 - smooth(1.0, 4.2, adx)) * 0.5;
    r = r * (1 - t) + 0.74 * t;
    g = g * (1 - t) + 0.62 * t;
    b = b * (1 - t) + 0.46 * t;
    // fire light on the ground
    final w = _torchLight(x, z);
    if (w > 0) {
      r += w * 2.4;
      g += w * 1.1;
      b += w * 0.26;
    }
    out[0] = r;
    out[1] = g;
    out[2] = b;
  }

  @override
  void pose(double d, List<double> out) {
    final x = pathX(d);
    out[0] = x;
    out[1] = height(x, d) + 1.62;
    out[2] = d;
    out[3] = math.atan(pathX(d + 0.5) - pathX(d - 0.5));
    out[4] = -999;
  }

  // ------------------------------------------------------------ building

  static void _flame(MeshBuilder m, double x, double y, double z) {
    // two nested cones: orange outside, yellow-white core (raw colours: fire is a light source)
    const sides = 5;
    for (var layer = 0; layer < 2; layer++) {
      final rad = layer == 0 ? 0.13 : 0.075;
      final top = layer == 0 ? 0.55 : 0.40;
      final cb = layer == 0 ? const <double>[1.0, 0.42, 0.08] : const <double>[1.0, 0.80, 0.35];
      final ct = layer == 0 ? const <double>[1.0, 0.62, 0.18] : const <double>[1.0, 0.95, 0.65];
      final ring = <int>[];
      for (var k = 0; k < sides; k++) {
        final a = kTwoPi * k / sides + layer * 0.5;
        ring.add(m.v(x + math.cos(a) * rad, y, z + math.sin(a) * rad, cb[0], cb[1], cb[2]));
      }
      final tip = m.v(x, y + top, z, ct[0], ct[1], ct[2]);
      for (var k = 0; k < sides; k++) {
        m.t(ring[k], ring[(k + 1) % sides], tip);
      }
    }
  }

  /// A lit window: a small warm quad on the lane-side wall of a house (x fixed, spans z).
  static void _window(MeshBuilder m, double x, double y, double z, double w, double h, double dim) {
    final c0 = <double>[0.95 * dim, 0.62 * dim, 0.22 * dim];
    final a = m.v(x, y, z - w / 2, c0[0], c0[1], c0[2]);
    final b = m.v(x, y, z + w / 2, c0[0], c0[1], c0[2]);
    final c = m.v(x, y + h, z + w / 2, c0[0] * 1.1, c0[1] * 1.1, c0[2] * 1.1);
    final d = m.v(x, y + h, z - w / 2, c0[0] * 1.1, c0[1] * 1.1, c0[2] * 1.1);
    m.t(a, b, c);
    m.t(a, c, d);
  }

  @override
  Future<WorldData> build({void Function(double)? onProgress}) async {
    ShadeStyle.night();
    onProgress?.call(0.02);
    await Future<void>.delayed(Duration.zero);
    final rng = math.Random(66);
    final occ = <Occluder>[];

    // house plan: two rows each side of the lane
    final houses = <List<double>>[]; // x, z, w, d, h, yaw, side, row
    for (final side in <double>[-1.0, 1.0]) {
      var z = 4.0 + (side < 0 ? 0.0 : 3.0);
      while (z < end + 24) {
        final d = 5.0 + rng.nextDouble() * 3.5;
        final w = 6.0 + rng.nextDouble() * 3.0;
        final h = 3.0 + rng.nextDouble() * 2.2;
        final zc = z + d / 2;
        final inner = 4.0 + rng.nextDouble() * 0.7; // distance from the lane centre to the wall
        final x = pathX(zc) + side * (inner + w / 2);
        final gap = rng.nextDouble() < 0.18 ? 2.0 + rng.nextDouble() * 2.0 : 0.25;
        houses.add(<double>[x, zc, w, d, h, (rng.nextDouble() - 0.5) * 0.04, side, 0.0]);
        occ.add(Occluder(x, zc, math.max(w, d) * 0.55, h * 0.95, height(x, zc)));
        z += d + gap;
      }
      // a second, taller row behind
      z = 10.0;
      while (z < end + 30) {
        final d = 6.0 + rng.nextDouble() * 4.0;
        final w = 7.0 + rng.nextDouble() * 4.0;
        final h = 3.8 + rng.nextDouble() * 2.8;
        final zc = z + d / 2;
        final x = pathX(zc) + side * (4.7 + 9.5 + rng.nextDouble() * 5 + w / 2);
        houses.add(<double>[x, zc, w, d, h, (rng.nextDouble() - 0.5) * 0.3, side, 1.0]);
        occ.add(Occluder(x, zc, math.max(w, d) * 0.55, h * 0.95, height(x, zc)));
        z += d + 1.0 + rng.nextDouble() * 5.0;
      }
    }
    final hx = pathX(houseZ), hy = height(hx, houseZ);
    occ.add(Occluder(hx, houseZ, 6.5, 4.4, hy));

    final trees = <List<double>>[];
    for (var i = 0; i < 12; i++) {
      final z = 6 + rng.nextDouble() * (end + 10);
      final side = rng.nextBool() ? 1.0 : -1.0;
      final x = pathX(z) + side * (28 + rng.nextDouble() * 20);
      trees.add(<double>[x, z]);
      occ.add(Occluder(x, z, 2.4, 0.9, height(x, z) + 3.4));
    }

    final ext = <Mesh3D>[];
    H3Kit.buildCorridorTerrain(
      ext,
      height,
      _groundColor,
      pathX,
      xmin: -100,
      xmax: 100,
      zmin: -30,
      zmax: end + 50,
      halfWidth: 12.0,
      coarse: 2.0,
      sun: <double>[ShadeStyle.lx, ShadeStyle.ly, ShadeStyle.lz],
      occluders: occ,
      shadowStrength: 0.8,
    );
    onProgress?.call(0.55);
    await Future<void>.delayed(Duration.zero);

    final slabs = <int, MeshBuilder>{};
    MeshBuilder slab(double z) => slabs.putIfAbsent((z / 24).floor(), () => MeshBuilder());
    final tmp = List<double>.filled(3, 0.0);

    // warm a wall colour by the torch light that falls on it
    List<double> warm(double x, double z, List<double> c, double boost) {
      final w = _torchLight(x, z) * boost;
      tmp[0] = c[0] + w * 2.2;
      tmp[1] = c[1] + w * 1.0;
      tmp[2] = c[2] + w * 0.22;
      return tmp;
    }

    const mud = <double>[0.62, 0.50, 0.36];
    const stone = <double>[0.56, 0.50, 0.42];
    const roof = <double>[0.50, 0.41, 0.30];
    const door = <double>[0.10, 0.07, 0.05];
    for (final h in houses) {
      final mb = slab(h[1]);
      final isStone = rng.nextDouble() < 0.45;
      final base = isStone ? stone : mud;
      final c = <double>[...warm(h[0], h[1], base, 1.0)];
      final tc = <double>[...warm(h[0], h[1], roof, 0.4)];
      H3Kit.addBox(mb, height, h[0], h[1], h[2], h[3], h[4], h[5], c, top: tc);
      // a parapet / roof room
      if (rng.nextDouble() < 0.55) {
        H3Kit.addBox(mb, height, h[0] + (rng.nextDouble() - 0.5) * h[2] * 0.4, h[1] + (rng.nextDouble() - 0.5) * h[3] * 0.4,
            1.6 + rng.nextDouble() * 1.4, 1.6 + rng.nextDouble() * 1.2, 1.0 + rng.nextDouble() * 0.7, h[5], c,
            top: tc, sink: -h[4] + 0.2);
      }
      if (h[7] == 0.0) {
        // doorway on the lane side, and sometimes a dim lit window
        final wallX = h[0] - h[6] * (h[2] / 2);
        final dz = h[1] + (rng.nextDouble() - 0.5) * h[3] * 0.4;
        H3Kit.addBox(mb, height, wallX - h[6] * 0.06, dz, 0.2, 1.1, 2.0, 0.0, door, top: door, sink: 0.0);
        if (rng.nextDouble() < 0.16) {
          _window(mb, wallX - h[6] * 0.06, height(wallX, dz) + 2.3 + rng.nextDouble() * 0.6, h[1] + h[3] * 0.25, 0.6, 0.5, 0.5);
        }
      }
    }

    // the closed house at the end of the lane
    final hm = slab(houseZ);
    H3Kit.addBox(hm, height, hx, houseZ, 12.0, 8.0, 4.6, 0.0, <double>[...warm(hx, houseZ - 4, mud, 1.2)], top: roof);
    H3Kit.addBox(hm, height, hx, houseZ - 4.06, 1.3, 0.2, 2.2, 0.0, door, top: door, sink: 0.0);
    H3Kit.addBox(hm, height, hx - 4.2, houseZ - 2.0, 2.2, 2.0, 1.0, 0.0, mud, top: roof, sink: -4.45);

    // torches: dark post + two-layer flame
    const postCol = <double>[0.30, 0.22, 0.14];
    for (final t in torches) {
      final mb = slab(t[1]);
      final gy = height(t[0], t[1]);
      H3Kit.addBox(mb, height, t[0], t[1], 0.12, 0.12, 1.7, 0.0, postCol, top: postCol, sink: 0.05);
      _flame(mb, t[0], gy + 1.62, t[1]);
    }

    for (final t in trees) {
      H3Kit.addAcacia(slab(t[1]), rng, height, t[0], t[1]);
    }
    // stones and dry scrub in the open ground between and around the houses
    const rockCol = <double>[0.31, 0.23, 0.18];
    var count = 0, tries = 0;
    while (count < 260 && tries < 5000) {
      tries++;
      final z = -20 + rng.nextDouble() * (end + 60);
      final x = pathX(z) + (rng.nextDouble() * 2 - 1) * 70;
      final adx = (x - pathX(z)).abs();
      if (adx < 4.0 || (adx < 26 && z > 0 && z < end + 24)) continue; // the lane and the houses own this
      final sz = 0.5 + rng.nextDouble() * 3.0;
      H3Kit.addRock(slab(z), rng, height, x, z, sz, 0.55 + 0.4 * rng.nextDouble(), rockCol, rings: sz < 0.9 ? 3 : 5, seg: sz < 0.9 ? 6 : 8);
      count++;
    }
    for (var i = 0; i < 260; i++) {
      final z = -20 + rng.nextDouble() * (end + 50);
      final x = pathX(z) + (rng.nextDouble() * 2 - 1) * 40;
      if ((x - pathX(z)).abs() < 3.0) continue;
      if (i.isEven) {
        H3Kit.addShrub(slab(z), rng, height, x, z, const <double>[0.22, 0.28, 0.19]);
      } else {
        H3Kit.addGrass(slab(z), rng, height, x, z, const <double>[0.34, 0.32, 0.20], size: 0.3 + 0.35 * rng.nextDouble());
      }
    }
    for (final mb in slabs.values) {
      ext.add(mb.build());
    }
    onProgress?.call(0.85);
    await Future<void>.delayed(Duration.zero);
    H3Kit.addPebbles(ext, height, math.Random(67), 2600, -25, end + 25, pathX, 4.5, const <double>[0.46, 0.38, 0.30]);
    onProgress?.call(1.0);
    // dynamic flames: the renderer makes them flicker, spark and light their surroundings
    final fires = <FireSource>[
      for (final t in torches) FireSource(t[0], height(t[0], t[1]) + 1.9, t[1], size: 0.55),
    ];
    return WorldData(ext, <Mesh3D>[], fires: fires);
  }

  // ------------------------------------------------------------ narration

  @override
  List<HijraCard> get cards => const <HijraCard>[
        HijraCard(
          id: 'plot',
          at: 3,
          titleAr: 'دار الندوة',
          titleEn: 'The assembly house',
          bodyAr:
              'لما رأت قريش أصحاب النبي ﷺ يهاجرون إلى المدينة خافت أن يلحق بهم، فاجتمعت في دار الندوة تتشاور في أمره، وانتهى رأيهم — على ما ذكرت كتب السيرة — إلى أن يؤخذ من كل قبيلة فتًى شابٌّ قويّ، فيضربوه ضربة رجلٍ واحد، فيتفرّق دمه بين القبائل فلا يقدر بنو عبد مناف على حربهم جميعًا.',
          bodyEn:
              'When Quraysh saw the Prophet’s ﷺ companions migrating to Madinah, they feared he would follow, and met in Dar al-Nadwa to take counsel. As the books of Sirah relate, they settled on taking one strong young man from every tribe, to strike him together as one man, so that his blood would be spread among the tribes and Banu ‘Abd Manaf could not fight them all.',
          sourceAr: 'السيرة النبوية لابن هشام · زاد المعاد لابن القيم',
          sourceEn: 'Ibn Hisham, al-Sirah · Ibn al-Qayyim, Zad al-Ma‘ad',
        ),
        HijraCard(
          id: 'verse830',
          at: 34,
          pause: true,
          quran: true,
          titleAr: 'وَيَمْكُرُ اللَّهُ',
          titleEn: 'And Allah plans',
          bodyAr: '﴿وَإِذْ يَمْكُرُ بِكَ الَّذِينَ كَفَرُوا لِيُثْبِتُوكَ أَوْ يَقْتُلُوكَ أَوْ يُخْرِجُوكَ ۚ وَيَمْكُرُونَ وَيَمْكُرُ اللَّهُ ۖ وَاللَّهُ خَيْرُ الْمَاكِرِينَ﴾',
          bodyEn:
              '“And [remember] when those who disbelieved plotted against you to restrain you or kill you or expel you; but they plan, and Allah plans, and Allah is the best of planners.”',
          sourceAr: 'سورة الأنفال: 30 (نزلت في مكر قريش بالنبي ﷺ على ما ورد في التفسير)',
          sourceEn: 'Surat al-Anfal: 30 (revealed about Quraysh’s plot, as the commentaries relate)',
        ),
        HijraCard(
          id: 'noon',
          at: 80,
          titleAr: 'في نحر الظهيرة',
          titleEn: 'At the height of noon',
          bodyAr:
              'تقول عائشة رضي الله عنها: بينما نحن جلوسٌ في بيت أبي بكر في نحر الظهيرة قال قائل: هذا رسول الله ﷺ مقنّعًا في ساعةٍ لم يكن يأتينا فيها. قال أبو بكر: فداءٌ له أبي وأمي، والله ما جاء به في هذه الساعة إلا أمر. فاستأذن، فقال النبي ﷺ لأبي بكر: «أخرِج من عندك»، فقال: إنما هم أهلُك. قال: «فإني قد أُذن لي في الخروج». قال أبو بكر: الصحابة يا رسول الله؟ قال: «الصحبة». قالت عائشة: فرأيتُ أبا بكر يبكي. (بمعنى الرواية)',
          bodyEn:
              '‘A’ishah (may Allah be pleased with her) said: while we were sitting in Abu Bakr’s house at the height of noon, someone said: here is the Messenger of Allah ﷺ, covered, at an hour he never used to come. Abu Bakr said: may my father and mother be his ransom — nothing brought him at this hour but a matter of importance. He asked leave and came in, and the Prophet ﷺ said to Abu Bakr: “Send out whoever is with you.” He said: they are only your family. He said: “I have been given permission to leave.” Abu Bakr said: companionship, O Messenger of Allah? He said: “Companionship.” ‘A’ishah said: I saw Abu Bakr weeping. (given by meaning)',
          sourceAr: 'صحيح البخاري (حديث عائشة رضي الله عنها في الهجرة)',
          sourceEn: 'Sahih al-Bukhari (the hadith of ‘A’ishah on the Hijrah)',
        ),
        HijraCard(
          id: 'amanah',
          at: 118,
          titleAr: 'الأمانة قبل الرحيل',
          titleEn: 'The trusts, before leaving',
          bodyAr:
              'ذكر أهل السِّيَر أن النبي ﷺ أمر عليَّ بن أبي طالب رضي الله عنه أن ينام على فراشه ويتسجّى ببُرده الأخضر الحضرمي، وأن يؤدّي بعد ذلك الودائع التي كانت عند النبي ﷺ لأهلها، فقد كان أهل مكة — مع عدائهم — لا يأمنون على أموالهم أحدًا غيره، فكانوا يسمّونه الصادق الأمين. وللعلماء كلامٌ في إسناد بعض تفاصيل هذه الليلة.',
          bodyEn:
              'The Sirah writers mention that the Prophet ﷺ told ‘Ali ibn Abi Talib (may Allah be pleased with him) to sleep in his bed wrapped in his green Hadrami cloak, and afterwards to return to their owners the trusts left with the Prophet ﷺ — for the people of Makkah, despite their hostility, trusted no one else with their property, and used to call him the Truthful, the Trustworthy. Scholars have remarks about the chains of some details of this night.',
          sourceAr: 'السيرة النبوية لابن هشام · مسند أحمد (حديث ابن عباس رضي الله عنهما) — وفي بعض تفاصيله كلام',
          sourceEn: 'Ibn Hisham, al-Sirah · Musnad Ahmad (the hadith of Ibn ‘Abbas) — some details have been discussed',
        ),
        HijraCard(
          id: 'dust',
          at: 140,
          pause: true,
          titleAr: 'والقوم على الباب',
          titleEn: 'The men at the door',
          bodyAr:
              'اجتمع المتآمرون على باب بيته يرصدونه حتى ينام فيثبوا عليه. وذكر ابن إسحاق في السيرة أن النبي ﷺ خرج عليهم وهو يتلو مطلع سورة يس إلى قوله: ﴿فَأَغْشَيْنَاهُمْ فَهُمْ لَا يُبْصِرُونَ﴾، وأخذ حفنةً من تراب فذرّها على رؤوسهم، فلم يروه ومضى. ثم جاءهم آتٍ فأخبرهم أنه قد خرج. ورواية ابن إسحاق في هذا مرسلة، فتُذكر هنا للاستئناس لا للجزم.',
          bodyEn:
              'The conspirators gathered at the door of his house, watching until he slept so they could fall on him. Ibn Ishaq mentions in the Sirah that the Prophet ﷺ came out to them reciting the opening of Surat Ya-Sin up to “…and We covered them, so they do not see,” took a handful of dust and scattered it over their heads, and they did not see him as he went on. Then someone came and told them he had already left. Ibn Ishaq’s report here is mursal, so it is mentioned for reflection, not as certain.',
          sourceAr: 'السيرة النبوية لابن هشام (عن ابن إسحاق) — والرواية مرسلة',
          sourceEn: 'Ibn Hisham, al-Sirah (from Ibn Ishaq) — the report is mursal',
        ),
        HijraCard(
          id: 'verse369',
          at: 156,
          pause: true,
          quran: true,
          titleAr: 'سدٌّ من بين أيديهم',
          titleEn: 'A barrier before them',
          bodyAr: '﴿وَجَعَلْنَا مِن بَيْنِ أَيْدِيهِمْ سَدًّا وَمِنْ خَلْفِهِمْ سَدًّا فَأَغْشَيْنَاهُمْ فَهُمْ لَا يُبْصِرُونَ﴾',
          bodyEn:
              '“And We have put before them a barrier and behind them a barrier, and covered them, so they do not see.”',
          sourceAr: 'سورة يس: 9',
          sourceEn: 'Surat Ya-Sin: 9',
        ),
        HijraCard(
          id: 'window',
          at: end - 5,
          pause: true,
          titleAr: 'من خَوخةٍ في ظهر البيت',
          titleEn: 'Through a small door at the back',
          bodyAr:
              'ثم انطلق النبي ﷺ إلى بيت أبي بكر رضي الله عنه، فخرجا من خَوْخةٍ (بابٍ صغير) في ظهر بيته ليلًا، وقصدا غار ثور في أسفل مكة جهةَ الجنوب، وهي جهةٌ معاكسة لطريق المدينة، حتى لا يتبعهما أحد.',
          bodyEn:
              'Then the Prophet ﷺ went to the house of Abu Bakr (may Allah be pleased with him), and the two left by night through a small door in the back of his house and made for the cave of Thawr in the lower part of Makkah, to the south — the opposite direction to Madinah — so that no one would follow.',
          sourceAr: 'السيرة النبوية لابن هشام · صحيح البخاري',
          sourceEn: 'Ibn Hisham, al-Sirah · Sahih al-Bukhari',
        ),
      ];

  @override
  String get finaleTitleAr => 'خطّةٌ محكمة وقلبٌ متوكّل';
  @override
  String get finaleTitleEn => 'A careful plan, a trusting heart';
  @override
  String get finaleBodyAr =>
      'قريش دبّرت، والنبي ﷺ أخذ بالأسباب: ليلةٌ مختارة، وبيتٌ يُترك لأمين، وخروجٌ من باب خلفي، وجهةٌ مخالفة، ثم التوكّل على الله: ﴿وَيَمْكُرُونَ وَيَمْكُرُ اللَّهُ وَاللَّهُ خَيْرُ الْمَاكِرِينَ﴾. ومع ذلك لم يترك الأمانات: حتى في ساعة الخطر كان يهمّه أن تُردّ الودائع إلى أهلها.';
  @override
  String get finaleBodyEn =>
      'Quraysh schemed, and the Prophet ﷺ took the means: a chosen night, his bed left to a trustworthy man, a departure by a back door, an unexpected direction — and then trust in Allah: “They plan, and Allah plans, and Allah is the best of planners.” And he did not neglect trusts: even in the hour of danger it mattered to him that deposits be returned to their owners.';
  @override
  String get finaleNoteAr => 'المحطة التالية: غار ثور';
  @override
  String get finaleNoteEn => 'Next stop: the cave of Thawr';
}
