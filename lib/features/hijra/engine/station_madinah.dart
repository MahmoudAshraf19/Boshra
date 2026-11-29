import 'dart:math' as math;

import '../data/hijra_content.dart';
import 'h3_env.dart';
import 'h3_kit.dart';
import 'h3_math.dart';
import 'h3_mesh.dart';
import 'station.dart';

/// Station 5 — the entry into Madinah at sunset: a lane between mud-brick houses and palm gardens,
/// then an open plot (a date-drying yard) with cut palm stumps, levelled ground and stones —
/// where the first mosque of the city was later built. Land and buildings only: no people, no animals.
/// The place is imagined and simplified.
class MadinahStation extends HijraStation {
  const MadinahStation();

  static const double end = 240.0;
  static const double siteZ = 222.0; // centre of the open plot

  @override
  String get id => 'madinah';
  @override
  String get titleAr => 'دخول المدينة';
  @override
  String get titleEn => 'Entering Madinah';
  @override
  String get subtitleAr => 'أول جمعة، وأول خطبة، وموضع المسجد';
  @override
  String get subtitleEn => 'The first Friday, the first sermon, the site of the mosque';

  @override
  SceneEnv get env => SceneEnv.sunsetEnv;

  @override
  double get walkEnd => end;

  @override
  AudioZone audioZone(double d) => AudioZone.dusk;

  @override
  double walkSpeed(double d) => d > end - 34 ? lerpD(1.7, 0.9, smooth(end - 34, end - 4, d)) : 1.7;

  // ------------------------------------------------------------ terrain

  static double pathX(double z) => 3.5 * math.sin(z * 0.017) + 2.0 * math.sin(z * 0.049 + 1.1);

  /// 0 = open, 1 = the walled lanes of the village.
  static double village(double z) => smooth(25, 60, z) * (1 - smooth(siteZ - 34, siteZ - 14, z));

  static double height(double x, double z) {
    final adx = (x - pathX(z)).abs();
    final base = 0.003 * z;
    final big = (fbm(x * 0.03 + 8, z * 0.03, 121, 4) - 0.5) * 2;
    final side = math.max(0.0, adx - 24.0);
    final rise = 0.22 * math.pow(side, 1.1).toDouble() + big * 1.8 * smooth(10, 45, adx);
    final micro = (noise2(x * 0.6, z * 0.6, 122) - 0.5) * 0.12 + (noise2(x * 2.3, z * 2.3, 123) - 0.5) * 0.05;
    // a few shallow pits where old graves were dug up, and low mounds of rubble on the plot
    var pits = 0.0;
    for (var i = 0; i < 5; i++) {
      pits += H3Kit.bump(x, z, pathX(siteZ) + 7.0 + i * 2.2 * (i.isEven ? 1 : -1), siteZ - 8 + i * 4.5, 1.7, 0.18);
    }
    final rubble = H3Kit.bump(x, z, pathX(siteZ) - 8.5, siteZ + 4, 2.6, 0.45);
    return base + math.max(0.0, rise) + micro - pits + rubble;
  }

  static void _groundColor(double x, double z, double h, double slopeV, List<double> out) {
    final adx = (x - pathX(z)).abs();
    final n1 = noise2(x * 0.4, z * 0.4, 131);
    final n2 = noise2(x * 1.5, z * 1.5, 132);
    final n3 = noise2(x * 6.0, z * 6.0, 133);
    var r = 0.82, g = 0.69, b = 0.50;
    final dark = smooth(0.55, 0.8, n1) * 0.35;
    r = r * (1 - dark) + 0.52 * dark;
    g = g * (1 - dark) + 0.43 * dark;
    b = b * (1 - dark) + 0.33 * dark;
    final k = (0.82 + 0.36 * n2) * (0.88 + 0.24 * n3);
    r *= k;
    g *= k;
    b *= k;
    // green garden plots between the village and the palms
    final patch = smooth(0.5, 0.64, fbm(x * 0.05 + 40, z * 0.05, 134, 3));
    final green = patch * smooth(8, 16, adx) * (1 - smooth(siteZ - 20, siteZ - 6, z)) * smooth(10, 45, z);
    r = r * (1 - green) + 0.30 * green * k;
    g = g * (1 - green) + 0.42 * green * k;
    b = b * (1 - green) + 0.18 * green * k;
    // trodden lane
    final t = (1 - smooth(0.8, 2.8, adx)) * 0.5;
    r = r * (1 - t) + 0.84 * t;
    g = g * (1 - t) + 0.72 * t;
    b = b * (1 - t) + 0.54 * t;
    // bare, levelled earth on the open plot
    final sdx = x - pathX(siteZ), sdz = z - siteZ;
    final c = (1 - smooth(10, 20, math.sqrt(sdx * sdx + sdz * sdz * 0.6))) * 0.65;
    r = r * (1 - c) + 0.78 * c;
    g = g * (1 - c) + 0.65 * c;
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
    ShadeStyle.sunset(e.sunAz, e.sunEl);
    final sun = <double>[
      math.cos(e.sunEl) * math.sin(e.sunAz),
      math.sin(e.sunEl),
      math.cos(e.sunEl) * math.cos(e.sunAz),
    ];
    onProgress?.call(0.02);
    await Future<void>.delayed(Duration.zero);

    final rng = math.Random(55);
    final occ = <Occluder>[];

    // houses (both sides of the lane) and the low walls between them
    final houses = <List<double>>[]; // x, z, w, d, h, yaw
    final walls = <List<double>>[]; // x, z, w, yaw
    for (var z = 36.0; z < siteZ - 26; z += 13.0 + rng.nextDouble() * 6.0) {
      for (final side in <double>[-1.0, 1.0]) {
        if (rng.nextDouble() < 0.18) continue;
        final off = 11 + rng.nextDouble() * 6;
        final w = 5.0 + rng.nextDouble() * 3.0, d = 4.5 + rng.nextDouble() * 2.5, h = 2.9 + rng.nextDouble() * 1.4;
        final x = pathX(z) + side * off;
        houses.add(<double>[x, z, w, d, h, (rng.nextDouble() - 0.5) * 0.25]);
        occ.add(Occluder(x, z, math.max(w, d) * 0.62, h * 0.9, height(x, z)));
        // yard wall towards the lane
        final wx = pathX(z) + side * (off - d / 2 - 3.2);
        walls.add(<double>[wx, z + 1.0, w + 3.0, 0.0]);
        occ.add(Occluder(wx, z + 1.0, (w + 3.0) * 0.5, 0.7, height(wx, z)));
      }
    }

    // palms behind the houses and in gardens, thinning out on the open plot
    final palms = <List<double>>[];
    var tries = 0;
    while (palms.length < 64 && tries < 4000) {
      tries++;
      final z = 10 + rng.nextDouble() * (siteZ + 16);
      final side = rng.nextBool() ? 1.0 : -1.0;
      final off = 8 + rng.nextDouble() * 28;
      final x = pathX(z) + side * off;
      if (z > siteZ - 26 && off < 20 && !(side < 0 && off > 17)) continue; // keep the plot open
      if (fbm(x * 0.06, z * 0.06, 135, 3) < 0.38) continue;
      var clash = false;
      for (final h in houses) {
        if ((h[0] - x).abs() < h[2] * 0.6 + 1.2 && (h[1] - z).abs() < h[3] * 0.6 + 1.2) {
          clash = true;
          break;
        }
      }
      if (clash) continue;
      final th = 6.0 + rng.nextDouble() * 4.0;
      palms.add(<double>[x, z, th]);
      occ.add(Occluder(x, z, 2.7, 1.3, height(x, z) + th * 0.92));
    }

    // the plot: cut palm stumps, fallen trunks, rubble of old walls, stones
    final sx = pathX(siteZ);
    final stumps = <List<double>>[];
    for (var i = 0; i < 10; i++) {
      final a = rng.nextDouble() * kTwoPi;
      final r = 3 + rng.nextDouble() * 9;
      final x = sx + math.cos(a) * r * 1.3, z = siteZ + math.sin(a) * r;
      stumps.add(<double>[x, z]);
      occ.add(Occluder(x, z, 0.7, 0.6, height(x, z)));
    }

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
      shadowStrength: 0.88,
    );
    onProgress?.call(0.55);
    await Future<void>.delayed(Duration.zero);

    final slabs = <int, MeshBuilder>{};
    MeshBuilder slab(double z) => slabs.putIfAbsent((z / 24).floor(), () => MeshBuilder());

    const mud = <double>[0.72, 0.58, 0.41];
    const mudTop = <double>[0.58, 0.47, 0.33];
    const trunk = <double>[0.46, 0.35, 0.23];
    const stone = <double>[0.60, 0.53, 0.44];
    const stoneDark = <double>[0.40, 0.35, 0.30];

    for (final h in houses) {
      final mb = slab(h[1]);
      H3Kit.addBox(mb, height, h[0], h[1], h[2], h[3], h[4], h[5], mud, top: mudTop);
      // a smaller upper room on some houses, and a dark door
      if (rng.nextDouble() < 0.4) {
        H3Kit.addBox(mb, height, h[0] + 0.6, h[1] - 0.4, h[2] * 0.55, h[3] * 0.55, 2.2, h[5], mud, top: mudTop, sink: -h[4] + 0.15);
      }
    }
    for (final w in walls) {
      H3Kit.addBox(slab(w[1]), height, w[0], w[1], w[2], 0.5, 1.5 + 0.5 * rng.nextDouble(), w[3], mud, top: mudTop);
    }
    for (final p in palms) {
      H3Kit.addPalm(slab(p[1]), rng, height, p[0], p[1], tall: p[2]);
    }
    for (final st in stumps) {
      H3Kit.addBox(slab(st[1]), height, st[0], st[1], 0.5, 0.5, 0.55 + 0.35 * rng.nextDouble(), rng.nextDouble(), trunk, top: const <double>[0.62, 0.50, 0.34], sink: 0.1);
    }
    // fallen trunks
    for (var i = 0; i < 6; i++) {
      final x = sx + (rng.nextDouble() * 2 - 1) * 9, z = siteZ + (rng.nextDouble() * 2 - 1) * 8;
      H3Kit.addBox(slab(z), height, x, z, 4.5 + rng.nextDouble() * 2.5, 0.42, 0.42, rng.nextDouble() * 3.1, trunk, top: trunk, sink: 0.05);
    }
    // rubble of old walls
    for (var i = 0; i < 7; i++) {
      final x = sx - 9 + rng.nextDouble() * 5, z = siteZ - 5 + rng.nextDouble() * 12;
      H3Kit.addBox(slab(z), height, x, z, 1.4 + rng.nextDouble() * 1.8, 0.5, 0.35 + 0.5 * rng.nextDouble(), rng.nextDouble() * 3.1, stone, top: stoneDark);
    }
    // stones
    for (var i = 0; i < 40; i++) {
      final x = sx + (rng.nextDouble() * 2 - 1) * 14, z = siteZ + (rng.nextDouble() * 2 - 1) * 14;
      H3Kit.addRock(slab(z), rng, height, x, z, 0.2 + rng.nextDouble() * 0.45, 0.6, stone, rings: 3, seg: 6);
    }
    // grass, shrubs, far boulders
    for (var i = 0; i < 1100; i++) {
      final z = -20 + rng.nextDouble() * (end + 25);
      final x = pathX(z) + (rng.nextDouble() * 2 - 1) * 30;
      if ((x - pathX(z)).abs() < 1.0) continue;
      H3Kit.addGrass(slab(z), rng, height, x, z, const <double>[0.40, 0.42, 0.21], size: 0.3 + 0.4 * rng.nextDouble());
    }
    for (var i = 0; i < 70; i++) {
      final z = -20 + rng.nextDouble() * (end + 20);
      final x = pathX(z) + (rng.nextDouble() * 2 - 1) * 34;
      if ((x - pathX(z)).abs() < 1.4) continue;
      H3Kit.addShrub(slab(z), rng, height, x, z, const <double>[0.48, 0.46, 0.24]);
    }
    for (var i = 0; i < 90; i++) {
      final z = -20 + rng.nextDouble() * (end + 30);
      final x = pathX(z) + (rng.nextDouble() * 2 - 1) * 45;
      if ((x - pathX(z)).abs() < 2.0) continue;
      final sz = 0.4 + rng.nextDouble() * 1.2;
      H3Kit.addRock(slab(z), rng, height, x, z, sz, 0.55, const <double>[0.30, 0.25, 0.21], rings: sz < 0.9 ? 3 : 5, seg: sz < 0.9 ? 6 : 8);
    }
    for (final mb in slabs.values) {
      ext.add(mb.build());
    }
    onProgress?.call(0.85);
    await Future<void>.delayed(Duration.zero);
    H3Kit.addPebbles(ext, height, math.Random(56), 2400, -25, end + 25, pathX, 8.0, const <double>[0.66, 0.56, 0.43]);
    onProgress?.call(1.0);
    return WorldData(ext, <Mesh3D>[]);
  }

  // ------------------------------------------------------------ narration

  @override
  List<HijraCard> get cards => const <HijraCard>[
        HijraCard(
          id: 'jumua',
          at: 3,
          titleAr: 'من قُباء إلى المدينة',
          titleEn: 'From Quba to Madinah',
          bodyAr:
              'خرج النبي ﷺ من قُباء يوم الجمعة، فأدركته الجمعة في بني سالم بن عوف في بطن الوادي، فصلّاها بمن معه، وهي أول جمعة صلّاها في المدينة على ما ذكر أهل السِّيَر. ثم ركب إلى المدينة.',
          bodyEn:
              'The Prophet ﷺ left Quba on a Friday; the Friday prayer found him among Banu Salim ibn ‘Awf in the bottom of the valley, and he prayed it with those who were with him — the first Friday prayer he led in Madinah, as the Sirah writers mention. Then he rode on to Madinah.',
          sourceAr: 'السيرة النبوية لابن هشام (وتتفاوت الروايات في تفاصيل الأيام)',
          sourceEn: 'Ibn Hisham, al-Sirah (accounts differ in the details of the days)',
        ),
        HijraCard(
          id: 'welcome',
          at: 62,
          titleAr: 'كلٌّ يريد استضافته',
          titleEn: 'Everyone wants to host him',
          bodyAr:
              'ذكرت كتب السيرة أن أهل المدينة كانوا يعترضون الركب في الأزقّة، كلُّ بيتٍ يدعوه ليُنزله عندهم، فكان ﷺ يقول: «خلّوا سبيلها فإنها مأمورة» — يعني الناقة — حتى بركت في موضعٍ، ثم قامت وعادت فبركت فيه، فنزل. (بمعنى الرواية)',
          bodyEn:
              'The books of Sirah mention that the people of Madinah met the party in the lanes, each household inviting him to stay with them, and he would say: “Leave her way — she is under command” (meaning the camel) until she knelt at one place, rose, then returned and knelt there again, and he dismounted. (given by meaning)',
          sourceAr: 'السيرة النبوية لابن هشام',
          sourceEn: 'Ibn Hisham, al-Sirah',
        ),
        HijraCard(
          id: 'salam',
          at: 118,
          pause: true,
          titleAr: 'أول ما سُمع من كلامه',
          titleEn: 'The first words heard from him',
          bodyAr:
              'يروي عبد الله بن سلام رضي الله عنه أنه لما قدم النبي ﷺ المدينة انجفل الناس إليه، وكنتُ فيمن جاء، فلما تبيّنتُ وجهه عرفتُ أنه ليس بوجه كذّاب، وكان أولَ ما سمعتُه يقول: «أيها الناس، أفشوا السلام، وأطعموا الطعام، وصِلوا الأرحام، وصلّوا بالليل والناس نيام، تدخلوا الجنة بسلام».',
          bodyEn:
              '‘Abdullah ibn Salam (may Allah be pleased with him) relates that when the Prophet ﷺ came to Madinah the people rushed towards him, and I was among them; when I looked at his face I knew it was not the face of a liar. The first thing I heard him say was: “O people, spread peace, feed others, keep the ties of kinship, and pray at night while people sleep — you will enter Paradise in peace.”',
          sourceAr: 'سنن الترمذي · سنن ابن ماجه (وصحّحه جمع من المحدّثين)',
          sourceEn: 'Sunan al-Tirmidhi · Sunan Ibn Majah (graded authentic by many scholars)',
        ),
        HijraCard(
          id: 'site',
          at: siteZ - 26,
          pause: true,
          titleAr: 'موضع المسجد',
          titleEn: 'The site of the mosque',
          bodyAr:
              'يروي أنس بن مالك رضي الله عنه أنه ﷺ نزل في أعلى المدينة، ثم أمر ببناء المسجد، وكان موضعه مِرْبَدًا (موضعًا لتجفيف التمر) لغلامين يتيمين، وفيه نخلٌ وقبور المشركين وخَرِبٌ (أطلال)، فأمر بالنخل فقُطع، وبقبور المشركين فنُبشت، وبالخَرِب فسُوّيت، وصفّوا النخل قبلةً للمسجد. (بمعنى الرواية) ثم نزل ﷺ عند أبي أيوب الأنصاري رضي الله عنه.',
          bodyEn:
              'Anas ibn Malik (may Allah be pleased with him) relates that he ﷺ stayed in the upper part of Madinah, then ordered a mosque to be built. The place was a mirbad (a yard for drying dates) belonging to two orphan boys, with palms, graves of polytheists and ruins; he ordered the palms cut, the graves dug up and the ruins levelled, and they set the palm trunks in a row as the qiblah of the mosque. (given by meaning) Then he stayed at the house of Abu Ayyub al-Ansari (may Allah be pleased with him).',
          sourceAr: 'صحيح البخاري (حديث أنس رضي الله عنه في بناء المسجد)',
          sourceEn: 'Sahih al-Bukhari (the hadith of Anas on building the mosque)',
        ),
        HijraCard(
          id: 'light',
          at: end - 8,
          pause: true,
          titleAr: 'يومٌ أضاء فيه كل شيء',
          titleEn: 'A day when everything was lit',
          bodyAr:
              'قال أنس رضي الله عنه: «لما كان اليوم الذي دخل فيه رسول الله ﷺ المدينة أضاء منها كل شيء، فلما كان اليوم الذي مات فيه أظلم منها كل شيء». رواه الترمذي وغيره.',
          bodyEn:
              'Anas (may Allah be pleased with him) said: “On the day the Messenger of Allah ﷺ entered Madinah, everything in it was lit; and on the day he died, everything in it grew dark.” Reported by al-Tirmidhi and others.',
          sourceAr: 'سنن الترمذي (وقال: حسن صحيح غريب)',
          sourceEn: 'Sunan al-Tirmidhi (he said: hasan sahih gharib)',
        ),
      ];

  @override
  String get finaleTitleAr => 'هجرةٌ ثم بناء';
  @override
  String get finaleTitleEn => 'Migration, then building';
  @override
  String get finaleBodyAr =>
      'بدأ الطريق بخروجٍ خفيّ في ليلة، وانتهى بمدينةٍ تُبنى على الأخوّة والسلام والعبادة: إفشاء السلام، وإطعام الطعام، وصلة الأرحام، وبناء المسجد. ﴿وَاللَّهُ غَالِبٌ عَلَىٰ أَمْرِهِ﴾. وهذا ختام هذه المحاكاة التخيّلية لطريق الهجرة.';
  @override
  String get finaleBodyEn =>
      'The road began with a hidden departure in the night and ended in a city built on brotherhood, peace and worship: spreading peace, feeding others, keeping the ties of kinship, and building the mosque. “And Allah prevails in His affair.” This ends the imaginary simulation of the road of the Hijrah.';
  @override
  String get finaleNoteAr => 'تمّت محطات الطريق الخمس. جزاك الله خيرًا على المرور.';
  @override
  String get finaleNoteEn => 'All five stations are complete. May Allah reward you for walking this road.';
}
