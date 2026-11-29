import 'dart:math' as math;

import '../data/hijra_content.dart';
import 'h3_env.dart';
import 'h3_kit.dart';
import 'h3_math.dart';
import 'h3_mesh.dart';
import 'station.dart';

/// Station 4 — morning at Quba: a green oasis of palms and mud-brick houses at the edge of the
/// black lava fields, and the foundations of the first mosque. Land, plants and buildings only —
/// no people and no animals are drawn. The landscape is imaginary.
class QubaStation extends HijraStation {
  const QubaStation();

  static const double end = 226.0;
  static const double mosqueZ = 232.0;
  static const double mosqueSide = -9.0; // x offset from the path (left)
  static const double fortZ = 96.0;
  static const double fortSide = 17.0;

  @override
  String get id => 'quba';
  @override
  String get titleAr => 'قُباء';
  @override
  String get titleEn => 'Quba';
  @override
  String get subtitleAr => 'أول مسجد في الإسلام';
  @override
  String get subtitleEn => 'The first mosque in Islam';

  @override
  SceneEnv get env => SceneEnv.morningEnv;

  @override
  double get walkEnd => end;

  @override
  String? get nextId => 'madinah';

  @override
  AudioZone audioZone(double d) => d > 70 ? AudioZone.oasis : AudioZone.dayOpen;

  @override
  double walkSpeed(double d) => d > end - 36 ? lerpD(1.8, 0.9, smooth(end - 36, end - 4, d)) : 1.8;

  // ------------------------------------------------------------ terrain

  static double pathX(double z) => 5.0 * math.sin(z * 0.019) + 3.0 * math.sin(z * 0.052 + 0.5);

  /// 0 on the bare harrah, 1 inside the oasis.
  static double oasis(double z) => smooth(60, 125, z);

  static double height(double x, double z) {
    final adx = (x - pathX(z)).abs();
    final base = 0.004 * z;
    final big = (fbm(x * 0.03 + 5, z * 0.03, 101, 4) - 0.5) * 2;
    final side = math.max(0.0, adx - 14.0);
    var rise = (0.36 * (1 - 0.65 * oasis(z))) * math.pow(side, 1.1).toDouble() + big * 4.0 * smooth(8, 40, adx);
    if (rise < 0) rise = 0;
    final cap = 9.0 + 2.5 * fbm(x * 0.02, z * 0.02, 102, 3);
    if (rise > cap) rise = cap + (rise - cap) * 0.12;
    final micro = (noise2(x * 0.6, z * 0.6, 103) - 0.5) * 0.14 + (noise2(x * 2.1, z * 2.1, 104) - 0.5) * 0.05;
    final fort = H3Kit.bump(x, z, pathX(fortZ) + fortSide, fortZ, 9.0, 3.6);
    return base + rise + micro + fort;
  }

  static void _groundColor(double x, double z, double h, double slopeV, List<double> out) {
    final adx = (x - pathX(z)).abs();
    final n1 = noise2(x * 0.4, z * 0.4, 111);
    final n2 = noise2(x * 1.5, z * 1.5, 112);
    final n3 = noise2(x * 6.0, z * 6.0, 113);
    var r = 0.80, g = 0.68, b = 0.50;
    // black lava rock on the steep sides, mostly before the oasis
    final lava = math.max(smooth(0.07, 0.30, slopeV + (n1 - 0.5) * 0.25), smooth(15, 34, adx + (n1 - 0.5) * 10)) * (1 - 0.7 * oasis(z));
    r = r * (1 - lava) + 0.15 * lava;
    g = g * (1 - lava) + 0.13 * lava;
    b = b * (1 - lava) + 0.12 * lava;
    final k = (0.80 + 0.40 * n2) * (0.88 + 0.24 * n3);
    r *= k;
    g *= k;
    b *= k;
    // irrigated green plots between the palms
    final patch = smooth(0.46, 0.62, fbm(x * 0.05 + 30, z * 0.05, 114, 3));
    final green = oasis(z) * patch * smooth(5, 12, adx) * (1 - lava);
    r = r * (1 - green) + 0.30 * green * k;
    g = g * (1 - green) + 0.44 * green * k;
    b = b * (1 - green) + 0.18 * green * k;
    // trail
    final t = (1 - smooth(0.8, 2.5, adx)) * 0.5;
    r = r * (1 - t) + 0.84 * t;
    g = g * (1 - t) + 0.73 * t;
    b = b * (1 - t) + 0.55 * t;
    // trodden earth around the mosque site
    final mdx = x - (pathX(mosqueZ) + mosqueSide), mdz = z - mosqueZ;
    final c = (1 - smooth(6, 12, math.sqrt(mdx * mdx + mdz * mdz))) * 0.6;
    r = r * (1 - c) + 0.76 * c;
    g = g * (1 - c) + 0.64 * c;
    b = b * (1 - c) + 0.47 * c;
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

  @override
  Future<WorldData> build({void Function(double)? onProgress}) async {
    final e = env;
    ShadeStyle.morning(e.sunAz, e.sunEl);
    final sun = <double>[
      math.cos(e.sunEl) * math.sin(e.sunAz),
      math.sin(e.sunEl),
      math.cos(e.sunEl) * math.cos(e.sunAz),
    ];
    onProgress?.call(0.02);
    await Future<void>.delayed(Duration.zero);

    final rng = math.Random(44);
    final occ = <Occluder>[];

    // palms: dense in the oasis, a few before it
    final palms = <List<double>>[];
    var tries = 0;
    while (palms.length < 70 && tries < 4000) {
      tries++;
      final z = 40 + rng.nextDouble() * (end + 20 - 40);
      if (rng.nextDouble() > 0.15 + 0.85 * oasis(z)) continue;
      final side = rng.nextBool() ? 1.0 : -1.0;
      final off = 6 + rng.nextDouble() * 26;
      final x = pathX(z) + side * off;
      if (fbm(x * 0.06, z * 0.06, 115, 3) < 0.42 && oasis(z) > 0.2) continue; // clearings between groves
      if ((z - mosqueZ).abs() < 14 && x < pathX(z) + 1) continue; // keep the mosque site open
      if ((z - fortZ).abs() < 10 && side > 0 && off < 26) continue;
      final h = 6.0 + rng.nextDouble() * 4.0;
      palms.add(<double>[x, z, h]);
      occ.add(Occluder(x, z, 2.7, 1.3, height(x, z) + h * 0.92));
    }

    // mud-brick houses
    final houses = <List<double>>[];
    for (var i = 0; i < 9; i++) {
      final z = 128 + rng.nextDouble() * (end - 150);
      final side = rng.nextBool() ? 1.0 : -1.0;
      final x = pathX(z) + side * (10 + rng.nextDouble() * 12);
      if ((z - mosqueZ).abs() < 16 && side < 0) continue;
      houses.add(<double>[x, z, (rng.nextDouble() - 0.5) * 0.6, 4.0 + rng.nextDouble() * 2.5, 3.6 + rng.nextDouble() * 2.0]);
      occ.add(Occluder(x, z, 3.6, 2.4, height(x, z)));
    }

    // the first mosque: foundations + the fort on its hill
    final mx = pathX(mosqueZ) + mosqueSide;
    occ.add(Occluder(mx, mosqueZ, 5.0, 1.0, height(mx, mosqueZ)));
    final fx = pathX(fortZ) + fortSide;
    occ.add(Occluder(fx, fortZ, 4.4, 7.0, height(fx, fortZ)));

    final ext = <Mesh3D>[];
    H3Kit.buildCorridorTerrain(
      ext,
      height,
      _groundColor,
      pathX,
      xmin: -90,
      xmax: 90,
      zmin: -30,
      zmax: end + 40,
      halfWidth: 12.0,
      coarse: 2.0,
      sun: sun,
      occluders: occ,
      shadowStrength: 0.86,
    );
    onProgress?.call(0.55);
    await Future<void>.delayed(Duration.zero);

    final slabs = <int, MeshBuilder>{};
    MeshBuilder slab(double z) => slabs.putIfAbsent((z / 24).floor(), () => MeshBuilder());

    for (final p in palms) {
      H3Kit.addPalm(slab(p[1]), rng, height, p[0], p[1], tall: p[2]);
    }
    // black lava boulders (before and around the oasis)
    const basalt = <double>[0.30, 0.26, 0.23];
    var count = 0;
    tries = 0;
    while (count < 300 && tries < 6000) {
      tries++;
      final z = -20 + rng.nextDouble() * (end + 30);
      final spread = rng.nextDouble() < 0.7 ? 44.0 : 14.0;
      final x = pathX(z) + (rng.nextDouble() * 2 - 1) * spread;
      final adx = (x - pathX(z)).abs();
      if (adx < 1.8 && rng.nextDouble() < 0.9) continue;
      if (z > 120 && rng.nextDouble() < oasis(z) * 0.8) continue;
      const sizes = <double>[0.35, 0.5, 0.8, 1.2, 1.8, 2.5];
      final size = sizes[rng.nextInt(sizes.length)] * (0.8 + 0.5 * rng.nextDouble());
      H3Kit.addRock(slab(z), rng, height, x, z, size, 0.5 + 0.4 * rng.nextDouble(), basalt,
          rings: size < 0.9 ? 3 : 5, seg: size < 0.9 ? 6 : 8);
      count++;
    }
    // grass and low scrub; greener inside the oasis
    for (var i = 0; i < 1300; i++) {
      final z = -20 + rng.nextDouble() * (end + 25);
      final x = pathX(z) + (rng.nextDouble() * 2 - 1) * 30;
      if ((x - pathX(z)).abs() < 1.0) continue;
      final o = oasis(z);
      final leaf = <double>[0.46 - 0.18 * o, 0.42 + 0.02 * o, 0.22 - 0.02 * o];
      H3Kit.addGrass(slab(z), rng, height, x, z, leaf, size: 0.3 + 0.4 * rng.nextDouble());
    }
    for (var i = 0; i < 90; i++) {
      final z = -20 + rng.nextDouble() * (end + 20);
      final x = pathX(z) + (rng.nextDouble() * 2 - 1) * 28;
      if ((x - pathX(z)).abs() < 1.4) continue;
      H3Kit.addShrub(slab(z), rng, height, x, z, const <double>[0.46, 0.46, 0.24]);
    }

    // mud-brick houses with a low enclosure wall each
    const mud = <double>[0.70, 0.57, 0.40];
    const mudTop = <double>[0.56, 0.45, 0.32];
    for (final hs in houses) {
      final mb = slab(hs[1]);
      H3Kit.addBox(mb, height, hs[0], hs[1], hs[3], hs[4], 2.6, hs[2], mud, top: mudTop);
      // low yard wall in front
      H3Kit.addBox(mb, height, hs[0] + math.sin(hs[2]) * (hs[4] / 2 + 3.2), hs[1] - math.cos(hs[2]) * (hs[4] / 2 + 3.2), hs[3] + 4.0, 0.45, 0.9, hs[2], mud, top: mudTop);
    }

    // the fort (utum) on its hill — tall mud-brick tower with a darker top
    final fm = slab(fortZ);
    H3Kit.addBox(fm, height, fx, fortZ, 5.4, 5.4, 6.8, 0.25, mud, top: mudTop);
    H3Kit.addBox(fm, height, fx, fortZ, 4.2, 4.2, 8.4, 0.25, mud, top: mudTop, sink: -6.7);

    // the first mosque: a low stone foundation course on three sides, palm-trunk posts, stacked stones
    final mm = slab(mosqueZ);
    const stone = <double>[0.62, 0.55, 0.46];
    const stoneDark = <double>[0.40, 0.35, 0.30];
    const trunk = <double>[0.48, 0.36, 0.24];
    const w = 15.0, dep = 10.0;
    final ox = mx, oz = mosqueZ;
    // courses of stones along the walls (the front, facing the path, is left open)
    for (var i = 0; i < 12; i++) {
      final t = -w / 2 + w * (i + 0.5) / 12;
      H3Kit.addBox(mm, height, ox + t, oz + dep / 2, w / 12 - 0.05, 0.7, 0.55 + 0.25 * rng.nextDouble(), 0, stone, top: stoneDark);
      H3Kit.addBox(mm, height, ox + t, oz - dep / 2 + 3.0, w / 12 - 0.05, 0.7, 0.4 + 0.2 * rng.nextDouble(), 0, stone, top: stoneDark);
    }
    for (var i = 0; i < 8; i++) {
      final t = -dep / 2 + dep * (i + 0.5) / 8;
      H3Kit.addBox(mm, height, ox - w / 2, oz + t, 0.7, dep / 8 - 0.05, 0.5 + 0.25 * rng.nextDouble(), 0, stone, top: stoneDark);
      H3Kit.addBox(mm, height, ox + w / 2, oz + t, 0.7, dep / 8 - 0.05, 0.5 + 0.25 * rng.nextDouble(), 0, stone, top: stoneDark);
    }
    // palm-trunk posts for the roof
    for (var row = 0; row < 2; row++) {
      for (var i = 0; i < 4; i++) {
        final px = ox - w / 2 + 2.8 + i * (w - 5.6) / 3;
        final pz = oz - 0.5 + row * 3.8;
        H3Kit.addBox(mm, height, px, pz, 0.28, 0.28, 2.7, 0, trunk, top: trunk);
      }
    }
    // stacks of stones and palm logs for the builders
    for (var i = 0; i < 14; i++) {
      final a = rng.nextDouble() * 2.6 + 0.2;
      final x = ox - w / 2 - 3.5 - math.cos(a) * 2.5, z = oz - 2 + math.sin(a) * 4.0 + rng.nextDouble();
      H3Kit.addRock(mm, rng, height, x, z, 0.35 + rng.nextDouble() * 0.35, 0.55, stone, rings: 3, seg: 6);
    }
    for (var i = 0; i < 4; i++) {
      H3Kit.addBox(mm, height, ox + w / 2 + 4.5, oz - 3 + i * 0.5, 4.2, 0.3, 0.3 + i * 0.01, 0.1 * i, trunk, top: trunk);
    }
    // a well with a stone rim
    final wx = pathX(170) + 10.0;
    for (var i = 0; i < 4; i++) {
      final a = kTwoPi * i / 4;
      H3Kit.addBox(mm, height, wx + math.cos(a) * 0.8, 172 + math.sin(a) * 0.8, 1.0, 0.45, 0.6, a, stone, top: stoneDark);
    }
    for (final mb in slabs.values) {
      ext.add(mb.build());
    }
    onProgress?.call(0.85);
    await Future<void>.delayed(Duration.zero);
    H3Kit.addPebbles(ext, height, math.Random(45), 2600, -25, end + 25, pathX, 9.0, const <double>[0.64, 0.55, 0.43]);
    onProgress?.call(1.0);
    return WorldData(ext, <Mesh3D>[]);
  }

  // ------------------------------------------------------------ narration

  @override
  List<HijraCard> get cards => const <HijraCard>[
        HijraCard(
          id: 'arrive',
          at: 3,
          titleAr: 'نحو قُباء',
          titleEn: 'Towards Quba',
          bodyAr:
              'وصل النبي ﷺ وصاحبه إلى قُباء، على أطراف المدينة من جهة الجنوب، يوم الاثنين من ربيع الأول على المشهور، فنزل على بني عمرو بن عوف (ويُذكر أنه نزل على كلثوم بن الهِدْم). ومكث فيهم بضع عشرة ليلة في رواية البخاري، وفي السِّيَر أيام أقل، فتتفاوت المصادر.',
          bodyEn:
              'The Prophet ﷺ and his companion reached Quba, on the southern edge of Madinah, on a Monday of Rabi‘ al-Awwal according to the commonly cited account, and stayed with Banu ‘Amr ibn ‘Awf (it is said with Kulthum ibn al-Hidm). Al-Bukhari’s narration says he stayed some ten-odd nights; the books of Sirah mention fewer days, so the sources differ.',
          sourceAr: 'صحيح البخاري (حديث عائشة رضي الله عنها) · السيرة النبوية لابن هشام',
          sourceEn: 'Sahih al-Bukhari (the hadith of ‘A’ishah) · Ibn Hisham, al-Sirah',
        ),
        HijraCard(
          id: 'waiting',
          at: fortZ - 26,
          pause: true,
          titleAr: 'أهل المدينة ينتظرون',
          titleEn: 'The people of Madinah wait',
          bodyAr:
              'يروي الصحابة أن المسلمين في المدينة سمعوا بخروجه ﷺ من مكة، فكانوا يغدون كل غداة إلى الحَرّة ينتظرونه حتى تردّهم حرارة الظهيرة. فلما كان يومٌ وقد رجعوا، أوفى رجلٌ من اليهود على أُطُمٍ من آطامهم لأمرٍ ينظر إليه، فبصر برسول الله ﷺ وأصحابه مبيَّضين يزول بهم السراب، فصاح بأعلى صوته: «يا معاشر العرب، هذا جَدُّكم الذي تنتظرون!» فثار المسلمون إلى السلاح. (بمعنى الرواية)',
          bodyEn:
              'The Companions relate that the Muslims of Madinah had heard of his departure from Makkah, and went out each morning to the lava field to wait for him until the heat of noon drove them back. One day, after they had returned, a Jewish man climbed one of their fortresses for something he wanted to look at, and saw the Messenger of Allah ﷺ and his companions in white, the mirage clearing before them, and shouted at the top of his voice: “O people of the Arabs, here is your fortune that you were waiting for!” — and the Muslims rushed to their weapons. (given by meaning)',
          sourceAr: 'صحيح البخاري (حديث عروة عن الزبير رضي الله عنهما في الهجرة)',
          sourceEn: 'Sahih al-Bukhari (the narration of ‘Urwah from al-Zubayr on the Hijrah)',
        ),
        HijraCard(
          id: 'oasis',
          at: 150,
          titleAr: 'واحة النخيل',
          titleEn: 'The palm oasis',
          bodyAr:
              'قُباء قريةٌ من قرى المدينة في سَفْح الحَرّة، فيها النخيل والآبار والبيوت من اللَّبِن (الطوب النيّئ). والمشهد هنا تخيّلي مبسّط، ولا يُراد به تحديد موضع بعينه.',
          bodyEn:
              'Quba was a village of Madinah at the foot of the lava field, with palms, wells and houses of mud brick. The scene here is imaginary and simplified, and does not pin down any exact spot.',
          sourceAr: 'من كتب السيرة وتاريخ المدينة (وصفٌ عام)',
          sourceEn: 'From the Sirah and the histories of Madinah (a general description)',
        ),
        HijraCard(
          id: 'mosque',
          at: mosqueZ - 34,
          pause: true,
          titleAr: 'أول مسجد',
          titleEn: 'The first mosque',
          bodyAr:
              'أقام النبي ﷺ في قُباء وأسّس مسجدها، وهو أول مسجد بُني في الإسلام على أشهر الأقوال، وشارك الصحابة في بنائه بالحجارة. وكان ﷺ يأتي مسجد قُباء كل سبت راكبًا وماشيًا فيصلّي فيه ركعتين. وروى ابن ماجه أن من تطهّر في بيته ثم أتى مسجد قُباء فصلّى فيه كان له كأجر عمرة (وصحّحه جمع من المحدّثين).',
          bodyEn:
              'The Prophet ﷺ stayed at Quba and founded its mosque — the first mosque built in Islam according to the commonly cited account — and the Companions took part in building it with stones. He used to come to the mosque of Quba every Saturday, riding or on foot, and pray two rak‘ahs in it. Ibn Majah narrates that whoever purifies himself at home and then comes to Quba and prays in it has a reward like an ‘Umrah (many hadith scholars graded it authentic).',
          sourceAr: 'السيرة النبوية لابن هشام · صحيح البخاري ومسلم (إتيان قُباء) · ابن ماجه',
          sourceEn: 'Ibn Hisham, al-Sirah · Bukhari & Muslim (visiting Quba) · Ibn Majah',
        ),
        HijraCard(
          id: 'verse',
          at: end - 9,
          pause: true,
          quran: true,
          titleAr: 'أُسِّس على التقوى',
          titleEn: 'Founded on piety',
          bodyAr: '﴿لَمَسْجِدٌ أُسِّسَ عَلَى التَّقْوَىٰ مِنْ أَوَّلِ يَوْمٍ أَحَقُّ أَن تَقُومَ فِيهِ ۚ فِيهِ رِجَالٌ يُحِبُّونَ أَن يَتَطَهَّرُوا ۚ وَاللَّهُ يُحِبُّ الْمُطَّهِّرِينَ﴾',
          bodyEn:
              '“A mosque founded on piety from the first day is more worthy for you to stand in. In it are men who love to purify themselves, and Allah loves those who purify themselves.”',
          sourceAr: 'سورة التوبة: 108 (وللعلماء في المراد قولان: مسجد قُباء، أو المسجد النبوي)',
          sourceEn: 'Surat at-Tawbah: 108 (scholars say it refers either to the mosque of Quba or to the Prophet’s mosque)',
        ),
      ];

  @override
  String get finaleTitleAr => 'أول عملٍ: بناء مسجد';
  @override
  String get finaleTitleEn => 'The first act: building a mosque';
  @override
  String get finaleBodyAr =>
      'بعد طريقٍ طويل من الخوف والتدبير والصبر، كان أول ما فعله النبي ﷺ حين استقرّ أن بنى مسجدًا. فالغاية التي من أجلها هاجر هي عبادة الله وبناء مجتمعٍ على التقوى. وبقيت المحطة الأخيرة: دخول المدينة.';
  @override
  String get finaleBodyEn =>
      'After a long road of fear, planning and patience, the first thing the Prophet ﷺ did once settled was to build a mosque. The goal of the migration was the worship of Allah and a community built on piety. The last station remains: the entry into Madinah.';
  @override
  String get finaleNoteAr => 'المحطة التالية: دخول المدينة المنورة';
  @override
  String get finaleNoteEn => 'Next stop: entering Madinah';
}
