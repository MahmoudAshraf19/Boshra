import 'dart:math' as math;

import '../data/hijra_content.dart';
import 'h3_env.dart';
import 'h3_kit.dart';
import 'h3_math.dart';
import 'h3_mesh.dart';
import 'station.dart';

/// Station 1 — the night climb to the cave of Thawr.
///
/// Sizes follow the descriptions quoted in the cards (a hollow rock ~3.5 m x 3.5 m x 1.25 m,
/// western entrance ~70 cm high x 85 cm wide, near the summit, reached through ravines).
/// The landscape itself is imaginary.
class ThawrStation extends HijraStation {
  const ThawrStation();

  static const double zc = 200.0; // z of the cave spine origin (s = 0)
  static const double slope = 0.24;
  static const double floorY = slope * (zc - 30);
  static const double s0 = -1.2; // spine starts at the mouth
  static const double sEnd = 5.8; // inner end of the chamber

  @override
  String get id => 'thawr';
  @override
  String get titleAr => 'غار ثور';
  @override
  String get titleEn => 'The cave of Thawr';
  @override
  String get subtitleAr => 'الليلة الأولى: الصعود إلى الغار';
  @override
  String get subtitleEn => 'Night one: the climb to the cave';

  @override
  SceneEnv get env => SceneEnv.nightEnv;

  @override
  double get walkEnd => zc + 4.2;

  @override
  String? get nextId => 'qudayd';

  // ------------------------------------------------------------ terrain function

  static double pathX(double z) {
    final a = 1.0 - smooth(zc - 90, zc - 40, z);
    return a * (9 * math.sin(z * 0.035) + 5 * math.sin(z * 0.081 + 1.3));
  }

  static double baseH(double z) {
    final zz = z < zc - 30 ? z : zc - 30;
    return slope * zz + 110 * smooth(zc + 6, zc + 60, z);
  }

  static double height(double x, double z) {
    final dx = x - pathX(z);
    final adx = dx.abs();
    final bh = baseH(z);
    final side = math.max(0.0, adx - 6.0);
    final sideH = 0.46 * math.pow(side, 1.2).toDouble();
    final wSide = smooth(3.0, 26.0, adx);
    final big = (fbm(x * 0.03 + 10, z * 0.03, 3, 4) - 0.5) * 2;
    final mid = (fbm(x * 0.11 + 3, z * 0.11, 5, 3) - 0.5) * 2;
    final micro = noise2(x * 0.5, z * 0.5, 9) - 0.5;
    final hf = bh + sideH + big * 13.0 * wSide + mid * 2.2 * (0.3 + wSide) + micro * 0.8 * (0.4 + wSide);
    final w = smooth(1.2, 5.0, adx);
    final hp = bh + (noise2(x * 0.7, z * 0.7, 5) - 0.5) * 0.3;
    final h = lerpD(hp, hf, w);
    final pw = smooth(zc - 34, zc - 26, z) * (1 - smooth(zc + 22, zc + 34, z));
    final flatw = pw * (1 - smooth(11, 20, adx));
    final plat = floorY + (noise2(x * 0.3, z * 0.3, 4) - 0.5) * 0.15;
    return lerpD(h, plat, flatw);
  }

  // ------------------------------------------------------------ cave spine / profile

  static const List<List<double>> _keys = <List<double>>[
    <double>[-1.2, 0.425, 0.70], // western mouth ~85 cm wide x 70 cm high
    <double>[0.0, 0.425, 0.70],
    <double>[1.0, 0.50, 0.80],
    <double>[1.7, 1.30, 1.10],
    <double>[2.3, 1.75, 1.25], // the chamber: 3.5 m wide, 1.25 m high
    <double>[4.7, 1.75, 1.25], // ... about 3.5 m long
    <double>[5.4, 1.25, 1.00],
    <double>[5.8, 0.60, 0.70],
  ];

  /// out[0] = half width, out[1] = height of the tunnel at spine position s.
  static void prof(double s, List<double> out) {
    if (s <= _keys.first[0]) {
      out[0] = _keys.first[1];
      out[1] = _keys.first[2];
      return;
    }
    for (var i = 0; i < _keys.length - 1; i++) {
      final a = _keys[i], b = _keys[i + 1];
      if (s <= b[0]) {
        final t = smooth(a[0], b[0], s);
        out[0] = lerpD(a[1], b[1], t);
        out[1] = lerpD(a[2], b[2], t);
        return;
      }
    }
    out[0] = _keys.last[1];
    out[1] = _keys.last[2];
  }

  static double spineX(double s) => 0.35 * math.sin(s * 0.9) * smooth(1.5, 3.5, s);

  static double spineHeading(double s) => math.atan2(spineX(s + 0.05) - spineX(s - 0.05), 0.1);

  /// Eye height above the floor: the walker bends down, then crawls through the mouth.
  static double eyeHeight(double s) {
    if (s < -5) return 1.62;
    if (s < -1.5) return lerpD(1.62, 0.62, smooth(-5, -1.5, s));
    if (s < 1.0) return lerpD(0.62, 0.55, smooth(-1.5, 0.0, s));
    return lerpD(0.55, 0.85, smooth(1.0, 2.2, s));
  }

  @override
  double walkSpeed(double d) {
    final s = d - zc;
    if (s < -8) return 1.7;
    if (s < -1.5) return lerpD(1.7, 0.4, smooth(-8, -1.5, s));
    return 0.38;
  }

  @override
  void pose(double d, List<double> out) {
    final s = d - zc;
    if (s < s0) {
      final x = pathX(d);
      final gy = height(x, d);
      out[0] = x;
      out[1] = gy + eyeHeight(s);
      out[2] = d;
      out[3] = math.atan(pathX(d + 0.5) - pathX(d - 0.5));
    } else {
      out[0] = spineX(s);
      out[1] = floorY + eyeHeight(s);
      out[2] = d;
      out[3] = spineHeading(s);
    }
    out[4] = s;
  }

  @override
  AudioZone audioZone(double d) => (d - zc) > -0.8 ? AudioZone.cave : AudioZone.nightOpen;

  @override
  double caveAmount(double d) => clampD((d - zc + 1.5) / 3.0, 0.0, 1.0);

  @override
  bool inChamber(double d) => (d - zc) > 2.0;

  // ------------------------------------------------------------ building

  static bool _underMound(double x, double z) {
    final s = z - zc;
    if (s < s0 + 0.5 || s > sEnd + 0.6) return false;
    final p = <double>[0, 0];
    prof(s > sEnd ? sEnd : s, p);
    final thick = 0.5 + 2.4 * smooth(-1.2, 1.5, s);
    final wo = p[0] + thick * 0.3;
    return (x - spineX(s)).abs() < wo * 0.9;
  }

  static void _groundColor(double x, double z, double h, double slopeV, List<double> out) {
    final adx = (x - pathX(z)).abs();
    final nzN = noise2(x * 0.35, z * 0.35, 31);
    final nz2 = noise2(x * 1.3, z * 1.3, 32);
    final rockiness = smooth(0.10, 0.42, slopeV + (nzN - 0.5) * 0.35);
    var r = 0.62 * (1 - rockiness) + 0.30 * rockiness;
    var g = 0.49 * (1 - rockiness) + 0.20 * rockiness;
    var b = 0.35 * (1 - rockiness) + 0.15 * rockiness;
    final strata = 0.5 + 0.5 * math.sin(h * 1.9 + nzN * 7.0);
    final speck = noise2(x * 7.3, z * 7.3, 34);
    final k = (0.86 + 0.14 * strata) * (0.62 + 0.80 * nz2) * (0.85 + 0.3 * noise2(x * 3.1, z * 3.1, 33)) * (0.86 + 0.28 * speck);
    r *= k;
    g *= k;
    b *= k;
    final hi = smooth(18, 60, h - floorY) * 0.25;
    r = r * (1 - hi) + 0.22 * hi;
    g = g * (1 - hi) + 0.16 * hi;
    b = b * (1 - hi) + 0.13 * hi;
    final t = (1 - smooth(0.9, 3.2, adx)) * 0.55;
    r = r * (1 - t) + 0.66 * t;
    g = g * (1 - t) + 0.55 * t;
    b = b * (1 - t) + 0.42 * t;
    // two faint wheel / foot ruts either side of the centre line
    final rut = (1 - smooth(0.0, 0.22, (adx - 0.55).abs())) * (1 - smooth(1.2, 2.6, adx)) * 0.16;
    r *= 1 - rut;
    g *= 1 - rut;
    b *= 1 - rut;
    out[0] = r;
    out[1] = g;
    out[2] = b;
  }

  @override
  Future<WorldData> build({void Function(double)? onProgress}) async {
    ShadeStyle.night();
    final ext = <Mesh3D>[];
    onProgress?.call(0.02);
    await Future<void>.delayed(Duration.zero);
    final rng = math.Random(7);
    // plan the big things first so they can cast soft starlight shadows on the ground
    final rocks = <List<double>>[]; // x, z, size, sy
    final occ = <Occluder>[];
    var count = 0, tries = 0;
    while (count < 380 && tries < 7000) {
      tries++;
      final z = -20 + rng.nextDouble() * (zc - 4 + 20);
      final x = pathX(z) + (rng.nextDouble() * 80 - 40);
      final adx = (x - pathX(z)).abs();
      if (adx < 2.0 && rng.nextDouble() < 0.85) continue;
      if (z > zc - 40 && adx < 6.5) continue;
      const sizes = <double>[0.5, 0.7, 1.0, 1.4, 2.0, 2.8, 3.8];
      final size = sizes[rng.nextInt(sizes.length)] * (0.8 + 0.5 * rng.nextDouble());
      final sy = 0.55 + 0.4 * rng.nextDouble();
      rocks.add(<double>[x, z, size, sy]);
      if (size >= 1.3) occ.add(Occluder(x, z, size * 0.95, size * sy * 1.05, height(x, z)));
      count++;
    }
    final trees = <List<double>>[];
    for (var i = 0; i < 18; i++) {
      final z = 10 + rng.nextDouble() * (zc - 40 - 10);
      final side = rng.nextBool() ? 1.0 : -1.0;
      final x = pathX(z) + side * (7 + rng.nextDouble() * 19);
      trees.add(<double>[x, z]);
      occ.add(Occluder(x, z, 2.4, 0.9, height(x, z) + 3.6));
    }

    // fine mesh (0.8 m) along the walking path, coarse (2 m) further away
    H3Kit.buildCorridorTerrain(
      ext,
      height,
      _groundColor,
      pathX,
      xmin: -80,
      xmax: 80,
      zmin: -30,
      zmax: zc + 66,
      halfWidth: 12.0,
      coarse: 2.0,
      skipCell: _underMound,
      sun: <double>[ShadeStyle.lx, ShadeStyle.ly, ShadeStyle.lz],
      occluders: occ,
      shadowStrength: 0.8,
    );
    onProgress?.call(0.55);
    await Future<void>.delayed(Duration.zero);

    // boulders, acacias and shrubs (grouped in 24 m slabs for cheap culling)
    final slabs = <int, MeshBuilder>{};
    const rockCol = <double>[0.31, 0.23, 0.18];
    for (final r in rocks) {
      H3Kit.addRock(slab24(slabs, r[1]), rng, height, r[0], r[1], r[2], r[3], rockCol,
          rings: r[2] < 0.9 ? 3 : 5, seg: r[2] < 0.9 ? 6 : 8);
    }
    for (final t in trees) {
      H3Kit.addAcacia(slab24(slabs, t[1]), rng, height, t[0], t[1]);
    }
    for (var i = 0; i < 230; i++) {
      final z = -20 + rng.nextDouble() * (zc - 44 + 20);
      final x = pathX(z) + (rng.nextDouble() * 56 - 28);
      if ((x - pathX(z)).abs() < 1.3) continue;
      final mb = slabs.putIfAbsent((z / 24).floor(), () => MeshBuilder());
      H3Kit.addShrub(mb, rng, height, x, z, const <double>[0.22, 0.30, 0.20]);
    }
    // dry grass tufts, thicker beside the trail
    const dryGrass = <double>[0.34, 0.33, 0.20];
    for (var i = 0; i < 1100; i++) {
      final z = -20 + rng.nextDouble() * (zc - 40 + 20);
      final g = (rng.nextDouble() + rng.nextDouble() - 1.0) * 14;
      final x = pathX(z) + g;
      if (g.abs() < 0.9) continue;
      H3Kit.addGrass(slab24(slabs, z), rng, height, x, z, dryGrass, size: 0.3 + 0.35 * rng.nextDouble());
    }
    for (final mb in slabs.values) {
      ext.add(mb.build());
    }
    onProgress?.call(0.75);
    await Future<void>.delayed(Duration.zero);
    H3Kit.addPebbles(ext, height, math.Random(11), 3600, -25, zc - 36, pathX, 6.0, const <double>[0.40, 0.31, 0.24]);

    final cave = _buildCave();
    ext.add(cave[0]);
    onProgress?.call(1.0);
    return WorldData(
      ext,
      <Mesh3D>[cave[1]],
      light: InteriorLight(ex: 0.0, ey: floorY + 0.45, ez: zc + s0 + 0.2, entrance: 0.55, glow: 0.5),
    );
  }

  static MeshBuilder slab24(Map<int, MeshBuilder> slabs, double z) => slabs.putIfAbsent((z / 24).floor(), () => MeshBuilder());

  /// The hollow rock: an outer lumpy mound + the crawl-through mouth + the small chamber.
  static List<Mesh3D> _buildCave() {
    const n = 22;
    const step = 0.4;
    final inner = MeshBuilder();
    final outer = MeshBuilder();
    final sVals = <double>[];
    for (var s = s0; s <= sEnd - 0.001; s += step) {
      sVals.add(s);
    }
    sVals.add(sEnd);
    sVals.add(sEnd + 0.4); // degenerate inner end
    final sOut = <double>[...sVals, sEnd + 1.1, sEnd + 1.8, sEnd + 2.4];
    final p = <double>[0, 0];
    final col = List<double>.filled(3, 0.0);
    final rowsIn = <List<int>>[];
    for (final s in sVals) {
      prof(s, p);
      var hw = p[0], hh = p[1];
      if (s > sEnd) {
        hw = 0.06;
        hh = 0.1;
      }
      final phi = spineHeading(s);
      final cx = spineX(s), cz = zc + s;
      final rx = math.cos(phi), rz = -math.sin(phi);
      final row = <int>[];
      for (var j = 0; j < n; j++) {
        final th = kTwoPi * j / n;
        final u = math.cos(th), v = math.sin(th);
        final nz = noise2(s * 1.1 + u * 1.8, v * 1.8 + s * 0.4, 21);
        final f = 1 + 0.30 * (nz - 0.5);
        final yc = hh * 0.52;
        var y = v >= 0 ? yc + (hh - yc) * v : math.max(0.0, yc + yc * 1.35 * v);
        var xl = hw * u * f;
        if (v < -0.3) xl *= 0.9;
        if (v >= 0) y *= f;
        final px = cx + rx * xl, pz = cz + rz * xl, py = floorY + y;
        final floor = v < -0.3;
        var br = floor ? 0.50 : 0.36, bg = floor ? 0.41 : 0.27, bb = floor ? 0.31 : 0.21;
        if (v > 0.5) {
          br *= 0.82;
          bg *= 0.82;
          bb *= 0.82;
        }
        final k = 0.74 + 0.55 * noise2(s * 3.1 + j, j * 1.7, 22);
        br *= k;
        bg *= k;
        bb *= k;
        row.add(inner.v(px, py, pz, br * ShadeStyle.tintR * 1.2, bg * ShadeStyle.tintG * 1.2, bb * ShadeStyle.tintB * 1.2));
      }
      rowsIn.add(row);
    }
    for (var r = 0; r < sVals.length - 1; r++) {
      for (var j = 0; j < n; j++) {
        final j2 = (j + 1) % n;
        final a = rowsIn[r][j], b = rowsIn[r][j2];
        final c = rowsIn[r + 1][j], d = rowsIn[r + 1][j2];
        inner.t(a, c, b);
        inner.t(b, c, d);
      }
    }

    final rowsOut = <List<int>>[];
    for (final s in sOut) {
      prof(math.min(s, sEnd), p);
      var hw = p[0], hh = p[1];
      if (s > sEnd) {
        hw = 0.06;
        hh = 0.1;
      }
      final thick = 0.5 + 2.4 * smooth(-1.2, 1.5, s);
      final thickTop = 0.55 + 1.9 * smooth(-1.2, 2.0, s);
      final taper = 1 - smooth(sEnd - 1.2, sEnd + 1.2, s);
      var wo = hw + thick * (0.3 + 0.7 * taper);
      var ho = hh + thickTop * taper;
      if (s > sEnd) {
        final k = clampD((s - sEnd - 0.4) / 2.0, 0.0, 1.0);
        wo = (hw + thick * 0.3) * (1 - 0.92 * k);
        ho = (hh + 0.3) * (1 - 0.85 * k);
      }
      final phi = spineHeading(s);
      final cx = spineX(s), cz = zc + s;
      final rx = math.cos(phi), rz = -math.sin(phi);
      final row = <int>[];
      for (var j = 0; j < n; j++) {
        final th = kTwoPi * j / n;
        final u = math.cos(th), v = math.sin(th);
        final nz = noise2(s * 0.7 + u * 2.2 + 40, v * 2.2 + s * 0.5, 23);
        final f = 1 + 0.5 * (nz - 0.5);
        final y = v >= 0 ? ho * math.pow(v, 0.8).toDouble() * f : -1.2;
        final xl = wo * u * f;
        final px = cx + rx * xl, pz = cz + rz * xl, py = floorY + y;
        var nx = rx * u, ny = math.max(v, 0.15), nzz = rz * u;
        final inv = 1.0 / math.sqrt(nx * nx + ny * ny + nzz * nzz);
        nx *= inv;
        ny *= inv;
        nzz *= inv;
        final nn = noise2(px * 0.6, pz * 0.6 + py * 0.5, 24);
        final bm = 0.72 + 0.55 * nn;
        final ao = clampD(0.8 + 0.3 * (py - floorY) / 3.0, 0.75, 1.05);
        shade(0.33 * bm, 0.24 * bm, 0.18 * bm, nx, ny, nzz, ao, col);
        row.add(outer.v(px, py, pz, col[0], col[1], col[2]));
      }
      rowsOut.add(row);
    }
    for (var r = 0; r < sOut.length - 1; r++) {
      for (var j = 0; j < n; j++) {
        final j2 = (j + 1) % n;
        final a = rowsOut[r][j], b = rowsOut[r][j2];
        final c = rowsOut[r + 1][j], d = rowsOut[r + 1][j2];
        outer.t(a, c, b);
        outer.t(b, c, d);
      }
    }
    // front lip: tunnel ring 0 -> outer ring 0 (exterior-lit copies of the inner ring)
    final innerMesh = inner.build(interior: true);
    final ann = <int>[];
    for (var j = 0; j < n; j++) {
      final vi = rowsIn[0][j];
      shade(0.26, 0.19, 0.14, 0, 0.25, -1, 0.75, col);
      ann.add(outer.v(innerMesh.pos[vi * 3], innerMesh.pos[vi * 3 + 1], innerMesh.pos[vi * 3 + 2], col[0], col[1], col[2]));
    }
    for (var j = 0; j < n; j++) {
      final j2 = (j + 1) % n;
      final a = ann[j], b = ann[j2];
      final c = rowsOut[0][j], d = rowsOut[0][j2];
      outer.t(a, c, b);
      outer.t(b, c, d);
    }
    return <Mesh3D>[outer.build(), innerMesh];
  }

  // ------------------------------------------------------------ narration

  @override
  List<HijraCard> get cards => const <HijraCard>[
        HijraCard(
          id: 'night',
          at: 2,
          titleAr: 'نحو الجنوب',
          titleEn: 'Towards the south',
          bodyAr:
              'بعد أن خرجا من مكة ليلًا، قصد النبي ﷺ وصاحبه أبو بكر رضي الله عنه غارًا في جبل ثور جنوبَ مكة، وهي جهة معاكسة لطريق المدينة، ليُضلّا من يطلبهما.',
          bodyEn:
              'Having left Makkah by night, the Prophet ﷺ and his companion Abu Bakr (may Allah be pleased with him) headed for a cave in Mount Thawr, south of Makkah — the opposite direction to Madinah — to mislead those pursuing them.',
          sourceAr: 'السيرة النبوية لابن هشام · صحيح البخاري (حديث عائشة رضي الله عنها)',
          sourceEn: 'Ibn Hisham, al-Sirah · Sahih al-Bukhari (the hadith of ‘A’ishah, may Allah be pleased with her)',
        ),
        HijraCard(
          id: 'mountain',
          at: 80,
          titleAr: 'الجبل والشِّعاب',
          titleEn: 'The mountain and its ravines',
          bodyAr:
              'يقع جبل ثور جنوب الحرم بنحو 4–5 كم، ويُذكر أن ارتفاعه نحو 750 م فوق سطح البحر (تتفاوت المصادر بين 728 و754 م). والغار قريب من القمة في جهته الشمالية، والصعود إليه عبر شِعاب ووديان يستغرق اليوم نحو ساعة ونصف إلى ساعتين. مسافة المشهد هنا مضغوطة ومبسّطة.',
          bodyEn:
              'Mount Thawr lies some 4–5 km south of the Haram and is said to rise about 750 m above sea level (sources differ between 728 and 754 m). The cave is near the summit on its northern side; today the climb through ravines takes about an hour and a half to two hours. The distance in this scene is compressed and simplified.',
          sourceAr: 'موقع «اكتشف مكة» (discovermakkah.sa) · ويكيبيديا «جبل ثور»',
          sourceEn: 'Discover Makkah (discovermakkah.sa) · Wikipedia “Jabal Thawr”',
        ),
        HijraCard(
          id: 'rock',
          at: zc - 30,
          titleAr: 'صخرة مجوّفة',
          titleEn: 'A hollow rock',
          bodyAr:
              'الغار صخرة مجوّفة، يُذكر أن طولها نحو 3.5 م وعرضها نحو 3.5 م وارتفاعها نحو 1.25 م، ومدخله الغربي الذي دخل منه النبي ﷺ وصاحبه نحو 70 سم ارتفاعًا و85 سم عرضًا، فلا يُدخل إليه إلا بالانحناء والزحف. وتذكر بعض المصادر أن الفتحة الشرقية استُحدثت لاحقًا، ولذلك لا تظهر في هذا المشهد.',
          bodyEn:
              'The cave is a hollow rock, said to be about 3.5 m long, 3.5 m wide and 1.25 m high; its western entrance, the one the Prophet ﷺ and his companion entered by, is about 70 cm high and 85 cm wide, so one enters only by stooping and crawling. Some sources say the eastern opening was made later, so it does not appear in this scene.',
          sourceAr: 'موقع «اكتشف مكة» · إسلام ويب «غار ثور»',
          sourceEn: 'Discover Makkah · IslamWeb “The cave of Thawr”',
        ),
        HijraCard(
          id: 'three',
          at: zc + 1.4,
          titleAr: 'ثلاث ليالٍ',
          titleEn: 'Three nights',
          bodyAr:
              'مكثا في الغار ثلاث ليالٍ. كان عبد الله بن أبي بكر يبيت عندهما ثم يعود إلى مكة قبل الفجر ليأتيهما بأخبار قريش، وكان عامر بن فُهيرة يمرّ بأغنامه على الأثر ليُخفيه، وجهّزت لهما أسماء بنت أبي بكر رضي الله عنهم الزاد.',
          bodyEn:
              'They stayed in the cave three nights. ‘Abdullah ibn Abi Bakr would spend the night with them and return to Makkah before dawn with news of Quraysh; ‘Amir ibn Fuhayrah passed his sheep over the tracks to hide them; and Asma’ bint Abi Bakr (may Allah be pleased with them all) prepared their provisions.',
          sourceAr: 'صحيح البخاري · السيرة النبوية لابن هشام',
          sourceEn: 'Sahih al-Bukhari · Ibn Hisham, al-Sirah',
        ),
        HijraCard(
          id: 'verse',
          at: zc + 2.7,
          pause: true,
          quran: true,
          titleAr: 'ثاني اثنين',
          titleEn: 'The second of two',
          bodyAr: '﴿ثَانِيَ اثْنَيْنِ إِذْ هُمَا فِي الْغَارِ إِذْ يَقُولُ لِصَاحِبِهِ لَا تَحْزَنْ إِنَّ اللَّهَ مَعَنَا﴾',
          bodyEn:
              '“…the second of two, when they were in the cave, when he said to his companion: ‘Do not grieve; indeed Allah is with us.’”',
          sourceAr: 'سورة التوبة: 40',
          sourceEn: 'Surat at-Tawbah: 40',
        ),
        HijraCard(
          id: 'hadith',
          at: zc + 3.6,
          pause: true,
          titleAr: 'ما ظنّك باثنين؟',
          titleEn: 'What do you think of two?',
          bodyAr:
              'قال أبو بكر رضي الله عنه: «لو أنّ أحدَهم نظر إلى قدميه لأبصرنا تحت قدميه». فقال النبي ﷺ: «ما ظنُّك يا أبا بكر باثنين اللهُ ثالثُهما؟»',
          bodyEn:
              'Abu Bakr (may Allah be pleased with him) said: “If one of them looked at his feet, he would see us beneath his feet.” The Prophet ﷺ replied: “What do you think, Abu Bakr, of two whose third is Allah?”',
          sourceAr: 'متفق عليه (البخاري ومسلم)',
          sourceEn: 'Agreed upon (al-Bukhari and Muslim)',
        ),
      ];

  @override
  String get finaleTitleAr => 'اليقين مع الأخذ بالأسباب';
  @override
  String get finaleTitleEn => 'Certainty with taking the means';
  @override
  String get finaleBodyAr =>
      'خطّط النبي ﷺ تخطيطًا محكمًا: خرج ليلًا، واختار جهةً غير متوقعة، واستعان بدليل، وأُخفي الأثر… ثم كان القلب معلّقًا بالله: ﴿لَا تَحْزَنْ إِنَّ اللَّهَ مَعَنَا﴾. هذا هو الدرس الذي نحمله من هذا الطريق.';
  @override
  String get finaleBodyEn =>
      'The Prophet ﷺ planned with care: he left by night, chose an unexpected direction, took a guide, and the tracks were hidden… and then the heart was attached to Allah: “Do not grieve; indeed Allah is with us.” This is the lesson we carry from this road.';
  @override
  String get finaleNoteAr => 'المحطة التالية: الطريق الساحلي وخيمة أم معبد';
  @override
  String get finaleNoteEn => 'Next stop: the coastal road and the tent of Umm Ma‘bad';
}
