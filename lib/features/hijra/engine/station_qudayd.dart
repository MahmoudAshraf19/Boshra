import 'dart:math' as math;

import '../data/hijra_content.dart';
import 'h3_env.dart';
import 'h3_kit.dart';
import 'h3_math.dart';
import 'h3_mesh.dart';
import 'station.dart';

/// Station 2 — the coastal road in the heat of the day: a dry wadi between black lava fields
/// (harrah), a tall rock with a patch of shade, and the tent of Umm Ma'bad in Wadi Qudayd.
/// The landscape is imaginary; animals and a tent only — no people are depicted.
class QudaydStation extends HijraStation {
  const QudaydStation();

  static const double end = 238.0;
  static const double rockZ = 116.0; // the tall rock with the shade
  static const double tentZ = 226.0;

  @override
  String get id => 'qudayd';
  @override
  String get titleAr => 'طريق السواحل وخيمة أم معبد';
  @override
  String get titleEn => 'The coastal road and Umm Ma‘bad’s tent';
  @override
  String get subtitleAr => 'من الغار إلى وادي قُديد';
  @override
  String get subtitleEn => 'From the cave to Wadi Qudayd';

  @override
  SceneEnv get env => SceneEnv.noonEnv;

  @override
  double get walkEnd => end;

  @override
  String? get nextId => 'suraqa';

  @override
  AudioZone audioZone(double d) => AudioZone.dayOpen;

  @override
  double walkSpeed(double d) => d > end - 40 ? lerpD(1.9, 1.0, smooth(end - 40, end - 4, d)) : 1.9;

  // ------------------------------------------------------------ terrain

  static double pathX(double z) => 6.0 * math.sin(z * 0.022) + 3.5 * math.sin(z * 0.057 + 0.8);

  static double height(double x, double z) {
    final adx = (x - pathX(z)).abs();
    final base = 0.012 * z;
    final big = (fbm(x * 0.03 + 50, z * 0.03, 61, 4) - 0.5) * 2;
    final micro = noise2(x * 0.6, z * 0.6, 62) - 0.5;
    final side = math.max(0.0, adx - 15.0);
    var rise = 0.42 * math.pow(side, 1.12).toDouble() + big * 6.0 * smooth(8, 40, adx);
    if (rise < 0) rise = 0;
    // flat-topped lava fields (harrah)
    final cap = 11.0 + 3.0 * fbm(x * 0.02, z * 0.02, 63, 3);
    if (rise > cap) rise = cap + (rise - cap) * 0.10;
    final floorN = (fbm(x * 0.12 + 7, z * 0.12, 64, 3) - 0.5) * 0.5 + micro * 0.12;
    return base + rise + floorN;
  }

  static void _groundColor(double x, double z, double h, double slopeV, List<double> out) {
    final adx = (x - pathX(z)).abs();
    final n1 = noise2(x * 0.4, z * 0.4, 71);
    final n2 = noise2(x * 1.6, z * 1.6, 72);
    final n3 = noise2(x * 5.0, z * 5.0, 73);
    var r = 0.80, g = 0.68, b = 0.50;
    final m = math.max(smooth(0.06, 0.30, slopeV + (n1 - 0.5) * 0.25), smooth(14, 34, adx + (n1 - 0.5) * 10));
    r = r * (1 - m) + 0.15 * m;
    g = g * (1 - m) + 0.13 * m;
    b = b * (1 - m) + 0.12 * m;
    final red = smooth(0.62, 0.85, n1) * 0.35;
    r = r * (1 - red) + 0.62 * red;
    g = g * (1 - red) + 0.40 * red;
    b = b * (1 - red) + 0.28 * red;
    final k = (0.80 + 0.40 * n2) * (0.90 + 0.20 * n3);
    r *= k;
    g *= k;
    b *= k;
    final t = (1 - smooth(0.8, 2.4, adx)) * 0.5;
    r = r * (1 - t) + 0.86 * t;
    g = g * (1 - t) + 0.76 * t;
    b = b * (1 - t) + 0.58 * t;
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
    ShadeStyle.noon(e.sunAz, e.sunEl);
    final sun = <double>[
      math.cos(e.sunEl) * math.sin(e.sunAz),
      math.sin(e.sunEl),
      math.cos(e.sunEl) * math.cos(e.sunAz),
    ];
    onProgress?.call(0.02);
    await Future<void>.delayed(Duration.zero);

    final rng = math.Random(21);
    final occ = <Occluder>[];

    // the tall rock with the shade, and the tent: placed first so they cast shadows on the ground
    final rockX = pathX(rockZ) + 8.5;
    final rockY = height(rockX, rockZ);
    occ.add(Occluder(rockX, rockZ, 4.6, 7.2, rockY));
    final tentX = pathX(tentZ) + 9.0;
    final tentY = height(tentX, tentZ);
    occ.add(Occluder(tentX, tentZ, 3.2, 2.1, tentY));

    // acacias (their canopies cast shade too)
    final trees = <List<double>>[];
    for (var i = 0; i < 16; i++) {
      final z = 15 + rng.nextDouble() * (end - 40);
      final side = rng.nextBool() ? 1.0 : -1.0;
      final x = pathX(z) + side * (6 + rng.nextDouble() * 16);
      trees.add(<double>[x, z]);
      final y = height(x, z);
      occ.add(Occluder(x, z, 2.6, 1.0, y + 3.6));
    }

    final ext = <Mesh3D>[];
    H3Kit.buildTerrain(
      ext,
      height,
      _groundColor,
      xmin: -90,
      xmax: 90,
      zmin: -30,
      zmax: end + 36,
      cs: 1.7,
      chunk: 14,
      sun: sun,
      occluders: occ,
      shadowStrength: 0.88,
    );
    onProgress?.call(0.55);
    await Future<void>.delayed(Duration.zero);

    // lava boulders, shrubs, trees, the rock, the camp
    final slabs = <int, MeshBuilder>{};
    MeshBuilder slab(double z) => slabs.putIfAbsent((z / 24).floor(), () => MeshBuilder());

    const basalt = <double>[0.30, 0.26, 0.23];
    var count = 0, tries = 0;
    while (count < 380 && tries < 6000) {
      tries++;
      final z = -20 + rng.nextDouble() * (end + 30);
      final spread = rng.nextDouble() < 0.7 ? 46.0 : 14.0; // more rocks on the harrah sides
      final x = pathX(z) + (rng.nextDouble() * 2 - 1) * spread;
      final adx = (x - pathX(z)).abs();
      if (adx < 1.6 && rng.nextDouble() < 0.9) continue;
      if (z > end - 30 && adx < 12) continue;
      const sizes = <double>[0.4, 0.6, 0.9, 1.3, 1.9, 2.6];
      final size = sizes[rng.nextInt(sizes.length)] * (0.8 + 0.5 * rng.nextDouble());
      H3Kit.addRock(slab(z), rng, height, x, z, size, 0.5 + 0.4 * rng.nextDouble(), basalt);
      count++;
    }
    for (final t in trees) {
      H3Kit.addAcacia(slab(t[1]), rng, height, t[0], t[1], leaf: const <double>[0.38, 0.40, 0.20]);
    }
    for (var i = 0; i < 170; i++) {
      final z = -20 + rng.nextDouble() * (end + 20);
      final x = pathX(z) + (rng.nextDouble() * 2 - 1) * 30;
      if ((x - pathX(z)).abs() < 1.2) continue;
      H3Kit.addShrub(slab(z), rng, height, x, z, const <double>[0.50, 0.47, 0.25]);
    }

    // the tall rock (a pale granite slab) — its shade is baked on the ground
    H3Kit.addRock(slab(rockZ), rng, height, rockX, rockZ, 3.3, 1.75, const <double>[0.55, 0.47, 0.40], rings: 6, seg: 9);
    H3Kit.addRock(slab(rockZ), rng, height, rockX + 3.2, rockZ - 1.0, 1.7, 0.9, const <double>[0.50, 0.43, 0.36]);

    // Umm Ma'bad's camp: the tent, a few goats (one apart from the others), a pile of stones
    H3Kit.addTent(slab(tentZ), height, tentX, tentZ, lit: 0.95);
    final coats = <List<double>>[
      <double>[0.16, 0.12, 0.10],
      <double>[0.55, 0.50, 0.44],
      <double>[0.30, 0.20, 0.14],
      <double>[0.10, 0.09, 0.08],
    ];
    for (var i = 0; i < 9; i++) {
      final a = rng.nextDouble() * kTwoPi;
      final r = 3.5 + rng.nextDouble() * 6.0;
      final gx = tentX - 3.0 + math.cos(a) * r, gz = tentZ - 2.0 + math.sin(a) * r;
      H3Kit.addGoat(slab(tentZ), rng, height, gx, gz, rng.nextDouble() * kTwoPi, coat: coats[rng.nextInt(coats.length)]);
    }
    for (var i = 0; i < 7; i++) {
      final a = kTwoPi * i / 7;
      H3Kit.addRock(slab(tentZ), rng, height, tentX + 5.0 + math.cos(a) * 0.5, tentZ + 1.0 + math.sin(a) * 0.5, 0.28, 0.6, const <double>[0.30, 0.26, 0.22], rings: 3, seg: 6);
    }
    for (final mb in slabs.values) {
      ext.add(mb.build());
    }
    onProgress?.call(0.85);
    await Future<void>.delayed(Duration.zero);
    H3Kit.addPebbles(ext, height, math.Random(31), 2200, -25, end + 25, pathX, 9.0, const <double>[0.66, 0.57, 0.44]);
    onProgress?.call(1.0);
    return WorldData(ext, <Mesh3D>[]);
  }

  // ------------------------------------------------------------ narration

  @override
  List<HijraCard> get cards => const <HijraCard>[
        HijraCard(
          id: 'leave',
          at: 3,
          titleAr: 'ليلة الانطلاق',
          titleEn: 'The night of setting out',
          bodyAr:
              'بعد ثلاث ليالٍ في الغار أتاهما صاحبهما بالراحلتين، فارتحلا ومعهما عامر بن فُهيرة والدليل عبد الله بن أُريقط، وكان ماهرًا بالطرق وعلى دين قومه لكنهما أمِناه، فسلك بهم طريق السواحل.',
          bodyEn:
              'After three nights in the cave their guide brought the two mounts; they set out with ‘Amir ibn Fuhayrah and the guide ‘Abdullah ibn Uraiqit — skilled in the roads, though still on his people’s religion, yet they trusted him — and he took them by the coastal road.',
          sourceAr: 'صحيح البخاري (حديث عائشة رضي الله عنها في الهجرة)',
          sourceEn: 'Sahih al-Bukhari (the hadith of ‘A’ishah on the Hijrah)',
        ),
        HijraCard(
          id: 'coast',
          at: 55,
          titleAr: 'طريق السواحل',
          titleEn: 'The coastal road',
          bodyAr:
              'عدل بهم الدليل عن الطريق المعتاد إلى المدينة. ومن أودية هذه الناحية وادي قُديد، ويُذكر أن طوله نحو 150 كم، ينحدر من الشرق ويصبّ في البحر الأحمر، وبه الحِرار: أراضٍ بركانية سوداء الصخور. والمشهد هنا تخيّلي.',
          bodyEn:
              'The guide led them away from the usual road to Madinah. Among the valleys of this region is Wadi Qudayd, said to be about 150 km long, running down from the east into the Red Sea, with harrahs — black volcanic rock fields. The scene here is imaginary.',
          sourceAr: 'صحيح البخاري · ويكيبيديا «مسار الهجرة النبوية» (وتتفاوت المصادر في تحديد المواضع)',
          sourceEn: 'Sahih al-Bukhari · Wikipedia “The route of the Hijrah” (sources differ on exact places)',
        ),
        HijraCard(
          id: 'noonrock',
          at: rockZ - 14,
          pause: true,
          titleAr: 'ظلّ الصخرة',
          titleEn: 'The shade of the rock',
          bodyAr:
              'يروي أبو بكر رضي الله عنه: سرنا ليلتنا ويومنا حتى قام قائم الظهيرة، فنظرتُ هل أرى ظلًّا نأوي إليه، فإذا صخرةٌ بقيّةُ ظلّها، فسوّيتُ للنبي ﷺ مكانًا فيه وفرشتُ له… ثم جاء راعٍ بغنمه يريد من الصخرة مثل ما أردنا، فحلب لهم لبنًا، فشرب النبي ﷺ حتى رضيتُ. (بمعنى الرواية)',
          bodyEn:
              'Abu Bakr (may Allah be pleased with him) relates: we travelled through our night and our day until the noon hour came; I looked for shade to shelter in and found a rock with a remnant of shade; I levelled a place in it for the Prophet ﷺ and spread something for him… then a shepherd came with his sheep wanting of the rock what we wanted, and he milked some milk for them, and the Prophet ﷺ drank until I was content. (given by meaning)',
          sourceAr: 'صحيح البخاري (حديث أبي بكر رضي الله عنه)',
          sourceEn: 'Sahih al-Bukhari (the hadith of Abu Bakr, may Allah be pleased with him)',
        ),
        HijraCard(
          id: 'ummmabad',
          at: tentZ - 12,
          pause: true,
          titleAr: 'خيمة أم معبد',
          titleEn: 'The tent of Umm Ma‘bad',
          bodyAr:
              'ورد في كتب السيرة أنهم نزلوا بخيمة أم معبد الخُزاعية في وادي قُديد، وكانت تُطعم وتسقي المارّة، فطلبوا منها لحمًا أو تمرًا يشترونه فلم تجد، ورأى النبي ﷺ شاةً خلّفها الجَهد عن الغنم، فاستأذنها في حلبها فأذنت، فمسح ضرعها ودعا الله، فدرّت، فسقى الجميع ثم حلب وترك عندها إناءً. وفي إسناد هذه الرواية كلام عند أهل الحديث، فتُذكر هنا للاستئناس.',
          bodyEn:
              'The books of Sirah mention that they stopped at the tent of Umm Ma‘bad al-Khuza‘iyyah in Wadi Qudayd; she used to feed and give drink to passers-by. They asked to buy meat or dates and she had none; the Prophet ﷺ saw a ewe that weakness had left behind the flock, asked her leave to milk it, and she agreed; he passed his hand over its udder and prayed to Allah, and it gave milk; all drank, then he milked again and left a vessel with her. Hadith scholars have remarks on the chain of this report, so it is mentioned here for reflection only.',
          sourceAr: 'ابن سعد في «الطبقات» · الحاكم في «المستدرك» (وفي إسنادها كلام)',
          sourceEn: 'Ibn Sa‘d, al-Tabaqat · al-Hakim, al-Mustadrak (the chain has been discussed)',
        ),
      ];

  @override
  String get finaleTitleAr => 'القليل الذي يُبارَك';
  @override
  String get finaleTitleEn => 'The little that is blessed';
  @override
  String get finaleBodyAr =>
      'لم يكن عند أم معبد إلا شاةٌ ضعيفة، ومع ذلك قيل إن الله بارك فيها بدعاء النبي ﷺ. وفي طريقٍ طويل — يُذكر أنه نحو 380 كم في ثمانية أيام — بقي القلب مطمئنًّا: ﴿إِنَّ اللَّهَ مَعَنَا﴾.';
  @override
  String get finaleBodyEn =>
      'Umm Ma‘bad had only a weak ewe, yet it is said that Allah blessed it through the Prophet’s ﷺ prayer. And on a long road — said to be about 380 km in eight days — the heart stayed at ease: “Indeed Allah is with us.”';
  @override
  String get finaleNoteAr => 'المحطة التالية: سُراقة بن مالك';
  @override
  String get finaleNoteEn => 'Next stop: Suraqah ibn Malik';
}
