import 'dart:math' as math;

import '../data/hijra_content.dart';
import 'h3_env.dart';
import 'h3_kit.dart';
import 'h3_math.dart';
import 'h3_mesh.dart';
import 'station.dart';

/// Station 3 — the pursuit of Suraqah ibn Malik, late afternoon on open, hard, gravelly ground.
/// Only land, light and the marks left in the earth are drawn: no people and no horse.
/// The landscape is imaginary; the sources differ about the exact place.
class SuraqaStation extends HijraStation {
  const SuraqaStation();

  static const double end = 214.0;
  static const double sinkZ = 148.0; // where the ground is churned
  static const double sinkOffX = 0.8;

  @override
  String get id => 'suraqa';
  @override
  String get titleAr => 'سُراقة بن مالك';
  @override
  String get titleEn => 'Suraqah ibn Malik';
  @override
  String get subtitleAr => 'من الطلب إلى الحماية';
  @override
  String get subtitleEn => 'From pursuit to protection';

  @override
  SceneEnv get env => SceneEnv.afternoonEnv;

  @override
  double get walkEnd => end;

  @override
  String? get nextId => 'quba';

  @override
  AudioZone audioZone(double d) => AudioZone.dayOpen;

  @override
  double walkSpeed(double d) {
    // a little slower where the ground is churned, and at the very end
    final near = 1 - smooth(4.0, 22.0, (d - sinkZ).abs());
    final v = lerpD(1.9, 1.15, near);
    return d > end - 30 ? lerpD(v, 1.0, smooth(end - 30, end - 4, d)) : v;
  }

  // ------------------------------------------------------------ terrain

  static double pathX(double z) => 4.5 * math.sin(z * 0.02) + 2.5 * math.sin(z * 0.06 + 1.0);

  static double height(double x, double z) {
    final adx = (x - pathX(z)).abs();
    final base = -0.008 * z;
    final d = (fbm(x * 0.045 + 20, z * 0.045, 81, 4) - 0.5) * 2; // low dunes
    final dunes = 1.7 * math.max(0.0, d) * smooth(5, 28, adx);
    final far = 0.09 * math.pow(math.max(0.0, adx - 34), 1.18).toDouble();
    final micro = (noise2(x * 0.5, z * 0.5, 82) - 0.5) * 0.16 + (noise2(x * 1.9, z * 1.9, 83) - 0.5) * 0.05;
    final pit = H3Kit.bump(x, z, pathX(sinkZ) + sinkOffX, sinkZ, 3.4, 0.46);
    return base + dunes + far + micro - pit;
  }

  static void _groundColor(double x, double z, double h, double slopeV, List<double> out) {
    final adx = (x - pathX(z)).abs();
    final n1 = noise2(x * 0.35, z * 0.35, 91);
    final n2 = noise2(x * 1.4, z * 1.4, 92);
    final n3 = noise2(x * 5.0, z * 5.0, 93);
    final d = (fbm(x * 0.045 + 20, z * 0.045, 81, 4) - 0.5) * 2;
    // pale sand on the dunes, darker gravel pans between them
    final sand = smooth(0.0, 0.5, d);
    var r = 0.66 * (1 - sand) + 0.90 * sand;
    var g = 0.56 * (1 - sand) + 0.78 * sand;
    var b = 0.42 * (1 - sand) + 0.58 * sand;
    final gravel = smooth(0.45, 0.75, n1) * 0.5;
    r = r * (1 - gravel) + 0.50 * gravel;
    g = g * (1 - gravel) + 0.43 * gravel;
    b = b * (1 - gravel) + 0.34 * gravel;
    final k = (0.82 + 0.36 * n2) * (0.9 + 0.2 * n3);
    r *= k;
    g *= k;
    b *= k;
    // the beaten track
    final t = (1 - smooth(0.8, 2.6, adx)) * 0.4;
    r = r * (1 - t) + 0.82 * t;
    g = g * (1 - t) + 0.70 * t;
    b = b * (1 - t) + 0.52 * t;
    // the churned, darker patch
    final dx = x - (pathX(sinkZ) + sinkOffX), dz = z - sinkZ;
    final c = 1 - smooth(1.5, 5.5, math.sqrt(dx * dx + dz * dz));
    r = r * (1 - 0.55 * c) + 0.36 * 0.55 * c;
    g = g * (1 - 0.55 * c) + 0.27 * 0.55 * c;
    b = b * (1 - 0.55 * c) + 0.20 * 0.55 * c;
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
    ShadeStyle.golden(e.sunAz, e.sunEl);
    final sun = <double>[
      math.cos(e.sunEl) * math.sin(e.sunAz),
      math.sin(e.sunEl),
      math.cos(e.sunEl) * math.cos(e.sunAz),
    ];
    onProgress?.call(0.02);
    await Future<void>.delayed(Duration.zero);

    final rng = math.Random(33);
    final occ = <Occluder>[];

    // acacias (they cast long shadows in this light)
    final trees = <List<double>>[];
    for (var i = 0; i < 13; i++) {
      final z = 12 + rng.nextDouble() * (end - 30);
      if ((z - sinkZ).abs() < 14) continue;
      final side = rng.nextBool() ? 1.0 : -1.0;
      final x = pathX(z) + side * (7 + rng.nextDouble() * 20);
      trees.add(<double>[x, z]);
      occ.add(Occluder(x, z, 2.6, 1.0, height(x, z) + 3.6));
    }
    // a few large pale boulders
    final big = <List<double>>[];
    for (var i = 0; i < 7; i++) {
      final z = 20 + rng.nextDouble() * (end - 40);
      if ((z - sinkZ).abs() < 12) continue;
      final side = rng.nextBool() ? 1.0 : -1.0;
      final x = pathX(z) + side * (9 + rng.nextDouble() * 22);
      big.add(<double>[x, z, 1.6 + rng.nextDouble() * 1.6]);
      occ.add(Occluder(x, z, big.last[2] * 1.1, big.last[2] * 0.9, height(x, z)));
    }

    final ext = <Mesh3D>[];
    H3Kit.buildTerrain(
      ext,
      height,
      _groundColor,
      xmin: -90,
      xmax: 90,
      zmin: -30,
      zmax: end + 40,
      cs: 1.7,
      chunk: 14,
      sun: sun,
      occluders: occ,
      shadowStrength: 0.85,
    );
    onProgress?.call(0.55);
    await Future<void>.delayed(Duration.zero);

    final slabs = <int, MeshBuilder>{};
    MeshBuilder slab(double z) => slabs.putIfAbsent((z / 24).floor(), () => MeshBuilder());

    for (final t in trees) {
      H3Kit.addAcacia(slab(t[1]), rng, height, t[0], t[1], leaf: const <double>[0.40, 0.42, 0.21]);
    }
    for (final b in big) {
      H3Kit.addRock(slab(b[1]), rng, height, b[0], b[1], b[2], 0.7 + 0.3 * rng.nextDouble(), const <double>[0.66, 0.56, 0.45], rings: 5, seg: 9);
    }
    // dry shrubs and scattered stones
    for (var i = 0; i < 150; i++) {
      final z = -20 + rng.nextDouble() * (end + 30);
      final x = pathX(z) + (rng.nextDouble() * 2 - 1) * 38;
      if ((x - pathX(z)).abs() < 1.3) continue;
      H3Kit.addShrub(slab(z), rng, height, x, z, const <double>[0.62, 0.55, 0.30]);
    }
    var count = 0, tries = 0;
    while (count < 140 && tries < 3000) {
      tries++;
      final z = -20 + rng.nextDouble() * (end + 30);
      final x = pathX(z) + (rng.nextDouble() * 2 - 1) * 40;
      if ((x - pathX(z)).abs() < 2.0) continue;
      const sizes = <double>[0.3, 0.45, 0.7, 1.0, 1.4];
      H3Kit.addRock(slab(z), rng, height, x, z, sizes[rng.nextInt(sizes.length)] * (0.8 + 0.5 * rng.nextDouble()), 0.55, const <double>[0.55, 0.47, 0.38], rings: 4, seg: 7);
      count++;
    }

    // marks in the earth: clods thrown up around the churned patch, and a line of prints
    // coming along the track towards it (no animal is drawn).
    const clod = <double>[0.42, 0.31, 0.23];
    final cx = pathX(sinkZ) + sinkOffX;
    for (var i = 0; i < 26; i++) {
      final a = rng.nextDouble() * kTwoPi;
      final r = 1.2 + rng.nextDouble() * 3.4;
      final x = cx + math.cos(a) * r, z = sinkZ + math.sin(a) * r;
      H3Kit.addRock(slab(z), rng, height, x, z, 0.10 + rng.nextDouble() * 0.20, 0.55, clod, rings: 3, seg: 6);
    }
    for (var z = sinkZ - 46; z < sinkZ - 3; z += 1.5) {
      final side = ((z / 1.5).floor() % 2 == 0) ? -0.35 : 0.35;
      final x = pathX(z) + 0.6 + side + (rng.nextDouble() - 0.5) * 0.12;
      H3Kit.addRock(slab(z), rng, height, x, z, 0.11, 0.5, clod, rings: 2, seg: 5);
    }
    for (final mb in slabs.values) {
      ext.add(mb.build());
    }
    onProgress?.call(0.85);
    await Future<void>.delayed(Duration.zero);
    H3Kit.addPebbles(ext, height, math.Random(34), 2400, -25, end + 25, pathX, 10.0, const <double>[0.64, 0.54, 0.42]);
    onProgress?.call(1.0);
    return WorldData(ext, <Mesh3D>[]);
  }

  // ------------------------------------------------------------ narration

  @override
  List<HijraCard> get cards => const <HijraCard>[
        HijraCard(
          id: 'reward',
          at: 3,
          titleAr: 'جائزة لمن يأتي بهما',
          titleEn: 'A prize for bringing them back',
          bodyAr:
              'جعلت قريش دِيَةً لمن قتل النبي ﷺ وصاحبه أو أسرهما، ويُذكر في بعض الروايات أنها مئة ناقة لكل واحد منهما. وانتشر الطلب في الطرق والمياه، فبلغ الخبر قبيلة بني مُدلِج.',
          bodyEn:
              'Quraysh set a blood-price for whoever killed or captured the Prophet ﷺ and his companion — some accounts say a hundred camels for each — and the search spread along the roads and wells, until word reached the tribe of Banu Mudlij.',
          sourceAr: 'صحيح البخاري · السيرة النبوية لابن هشام (وتتفاوت الروايات في مقدار الجائزة)',
          sourceEn: 'Sahih al-Bukhari · Ibn Hisham, al-Sirah (accounts differ on the amount)',
        ),
        HijraCard(
          id: 'pursuit',
          at: 48,
          titleAr: 'سُراقة يتبعهما',
          titleEn: 'Suraqah follows',
          bodyAr:
              'يروي سُراقة بن مالك المُدلجي رضي الله عنه أن رجلًا أخبره أنه رأى أشخاصًا على الساحل، فظنّهم هم، وأراد الجائزة، فأخفى الأمر وخرج بفرسه من وراء البيوت. ثم استقسم بالأزلام: أيضرّهم أم لا؟ فخرج ما يكره: «لا تضرّهم»، لكنه عصى وتبعهم طمعًا في المئة ناقة. (بمعنى الرواية)',
          bodyEn:
              'Suraqah ibn Malik al-Mudlaji (may Allah be pleased with him) relates that a man told him he had seen figures on the coast; he thought it was them and wanted the prize, so he kept it quiet and rode out on his mare from behind the houses. He cast the divining arrows — shall I harm them or not? — and the one he disliked came out: “Do not harm them.” Yet he disobeyed and followed, tempted by the hundred camels. (given by meaning)',
          sourceAr: 'صحيح البخاري (حديث سُراقة رضي الله عنه)',
          sourceEn: 'Sahih al-Bukhari (the narration of Suraqah, may Allah be pleased with him)',
        ),
        HijraCard(
          id: 'sink',
          at: sinkZ - 13,
          pause: true,
          titleAr: 'الأرض تمسك قوائم الفرس',
          titleEn: 'The ground holds the mare',
          bodyAr:
              'قال سُراقة: فلمّا دنوتُ منهم عثرت بي فرسي فخررت عنها، ثم ركبتُ، حتى سمعتُ قراءة النبي ﷺ وهو لا يلتفت وأبو بكر يكثر الالتفات، فساخت يدا فرسي في الأرض حتى بلغتا الركبتين، فخررتُ عنها، ثم زجرتُها فنهضت، فلم تكد تُخرج يديها، فإذا لأثر يديها غُبارٌ ساطعٌ في السماء مثلُ الدخان. (بمعنى الرواية)',
          bodyEn:
              'Suraqah said: when I drew near, my mare stumbled and I fell; I mounted again, until I could hear the recitation of the Prophet ﷺ — he did not look around, while Abu Bakr kept looking — and my mare’s forelegs sank into the ground up to the knees; I fell off, drove her on, and she barely got her legs out; and where her forelegs had been, a dust rose into the sky like smoke. (given by meaning)',
          sourceAr: 'صحيح البخاري (حديث سُراقة رضي الله عنه) · وتتفاوت الروايات في موضع اللقاء',
          sourceEn: 'Sahih al-Bukhari (the narration of Suraqah) · accounts differ on the place of the encounter',
        ),
        HijraCard(
          id: 'safety',
          at: sinkZ + 5,
          pause: true,
          titleAr: 'طلب الأمان',
          titleEn: 'He asks for safety',
          bodyAr:
              'قال سُراقة: فعرفتُ أنه قد مُنع مني وأنه ظاهر، فناديتهم بالأمان، فوقفوا، وأخبرتُهم خبر قريش وما يريدون بهم، وعرضتُ عليهم الزاد والمتاع فلم يأخذوا، وقلتُ: أخفِ عنّا. وسألتُه كتابَ أمنٍ، فأمر عامرَ بن فُهيرة فكتب لي في رُقعةٍ من أَدَم. ثم رجعتُ، فجعلتُ لا ألقى أحدًا من الطلب إلا ردَدتُه وقلتُ: كُفيتم هذا الوجه. (بمعنى الرواية)',
          bodyEn:
              'Suraqah said: I knew then that he was protected and would prevail, so I called out for safety and they stopped. I told them what Quraysh intended, offered them provisions and supplies, which they did not take, and asked only that they keep my news hidden. I asked for a written assurance, and he told ‘Amir ibn Fuhayrah, who wrote it for me on a piece of leather. Then I went back, and every searcher I met I turned away, saying: “This side has been covered for you.” (given by meaning)',
          sourceAr: 'صحيح البخاري (حديث سُراقة رضي الله عنه)',
          sourceEn: 'Sahih al-Bukhari (the narration of Suraqah, may Allah be pleased with him)',
        ),
        HijraCard(
          id: 'kisra',
          at: sinkZ + 24,
          titleAr: 'وعدٌ يُذكر في السِّيَر',
          titleEn: 'A promise mentioned in the Sirah',
          bodyAr:
              'ذُكر في بعض كتب السيرة أن النبي ﷺ قال لسُراقة: «كيف بك إذا لبستَ سِوَارَي كسرى؟» وأنه تحقق في خلافة عمر رضي الله عنه. وفي إسناد هذا الخبر كلام عند أهل الحديث، فيُذكر هنا للاستئناس لا للجزم.',
          bodyEn:
              'Some books of Sirah mention that the Prophet ﷺ said to Suraqah: “How will you be when you wear the bracelets of Khosrow?” — and that it came true in the caliphate of ‘Umar (may Allah be pleased with him). Hadith scholars have remarks on the chain of this report, so it is mentioned for reflection, not as certain.',
          sourceAr: 'من كتب السيرة والدلائل (وفي إسناده كلام)',
          sourceEn: 'From books of Sirah and Dala’il (the chain has been discussed)',
        ),
        HijraCard(
          id: 'verse',
          at: end - 22,
          pause: true,
          quran: true,
          titleAr: 'وَاللَّهُ غَالِبٌ',
          titleEn: 'And Allah prevails',
          bodyAr: '﴿وَاللَّهُ غَالِبٌ عَلَىٰ أَمْرِهِ وَلَٰكِنَّ أَكْثَرَ النَّاسِ لَا يَعْلَمُونَ﴾',
          bodyEn: '“And Allah prevails in His affair, but most of the people do not know.”',
          sourceAr: 'سورة يوسف: 21',
          sourceEn: 'Surat Yusuf: 21',
        ),
      ];

  @override
  String get finaleTitleAr => 'جاء طالبًا… فرجع حارسًا';
  @override
  String get finaleTitleEn => 'He came as a hunter… and went back as a guard';
  @override
  String get finaleBodyAr =>
      'خرج سُراقة طمعًا في مئة ناقة، فرأى أن الأمر ليس بيده، ثم رجع يردّ الطلب عنهما. ومن هذه القصة نتعلّم أن التدبير البشري لا يُغلب قدرَ الله، وأن القلوب بيده: ﴿وَاللَّهُ غَالِبٌ عَلَىٰ أَمْرِهِ﴾.';
  @override
  String get finaleBodyEn =>
      'Suraqah set out for a hundred camels, saw that the matter was not in his hands, and then turned back to ward the searchers away. From this story we learn that no human scheme overcomes Allah’s decree, and that hearts are in His hand: “And Allah prevails in His affair.”';
  @override
  String get finaleNoteAr => 'المحطة التالية: قُباء';
  @override
  String get finaleNoteEn => 'Next stop: Quba';
}
