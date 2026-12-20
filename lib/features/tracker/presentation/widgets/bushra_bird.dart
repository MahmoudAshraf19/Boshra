import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/services/location_service.dart';
import '../../../../core/services/weather_service.dart';
import '../../../bushra/data/bushra_life.dart';
import '../../../bushra/data/bushra_look.dart';
export '../../../bushra/data/bushra_look.dart';
import '../../../bushra/data/bushra_strings.dart';
import '../../../bushra/presentation/bushra_sheets.dart';
import '../../../prayer/data/repositories/prayer_repository.dart';
import '../../data/prayer_tracker.dart';

/// away = on a trip to the mosque (the bird is not in the garden) · waiting = calm, no guilt.
enum BirdMood { idle, singing, sleeping, sleepy, listening, waiting, happy, away }

/// Fired by the tracker when a prayer is logged → the bird celebrates.
class BushraEvents {
  BushraEvents._();
  static final ValueNotifier<DateTime?> celebrate = ValueNotifier<DateTime?>(null);
}

/// The garden keeper's name (the user can rename her).
class BushraPrefs {
  BushraPrefs._();
  static const _key = 'bird_name';

  static Future<String> name(bool ar) => nameFor(ar ? 'ar' : 'en');

  static Future<String> nameFor(String lang) async {
    final v = (await SharedPreferences.getInstance()).getString(_key);
    if (v != null && v.trim().isNotEmpty) return v.trim();
    return switch (lang) {
      'ar' || 'fa' || 'ur' => 'بشرى',
      'hi' => 'बुशरा',
      _ => 'Bushra',
    };
  }

  static Future<void> setName(String n) async => (await SharedPreferences.getInstance()).setString(_key, n.trim());
}

class BirdState {
  final BirdMood mood;
  final String message;
  const BirdState(this.mood, this.message);
}

/// Decides what the bird feels, from real facts: the clock, the prayer times, the tracker, the weather,
/// the Hijri calendar and what she remembers about the user. It never shows loss or guilt.
class BushraBrain {
  BushraBrain._();

  static DateTime? _add(DateTime? d, int minutes) => d?.add(Duration(minutes: minutes));

  /// Night = from 75 min after Isha (165 for night-owls) until 45 min before Fajr.
  static bool isNight(DateTime now, List<DateTime?> times, BushraLifeStore life) {
    final fajr = times[0], isha = times[4];
    final start = _add(isha, life.nightOwl ? 165 : 75);
    final wake = _add(fajr, life.fajrKeeper ? -75 : -45);
    return (start != null && now.isAfter(start)) || (wake != null && now.isBefore(wake));
  }

  static BirdState decide({
    required DateTime now,
    required List<DateTime?> times, // Fajr..Isha today
    required Map<String, int> tracker,
    required bool trackerUsed,
    required String name,
    required List<String> prayerNames,
    required BushraStrings s,
    required BushraLifeStore life,
    required BirdLook look,
    DateTime? celebrateAt,
    GardenWeather? weather,
    int tap = 0,
  }) {
    String t(String k, {String? prayer, int? n, int? min}) => s.t(k, name: name, prayer: prayer, n: n, min: min);

    if (celebrateAt != null && now.difference(celebrateAt).inSeconds.abs() < 8) {
      return BirdState(BirdMood.happy, t('celebrate'));
    }
    if (life.justBack) return BirdState(BirdMood.happy, t(life.justBackGift ? 'trip_back' : 'trip_back_nogift'));
    if (life.isAway) return BirdState(BirdMood.away, t('trip_away', min: life.awayMinutes));

    // adhan moments: she sings just before, and LISTENS (head tilted, quiet) while it is called
    DateTime? next;
    var nextI = -1;
    for (var i = 0; i < 5; i++) {
      final tm = times[i];
      if (tm != null && tm.isAfter(now.subtract(const Duration(seconds: 180)))) {
        next = tm;
        nextI = i;
        break;
      }
    }
    if (next != null) {
      final d = next.difference(now).inSeconds;
      if (d <= 120 && d > 20) return BirdState(BirdMood.singing, t('singing_soon', prayer: prayerNames[nextI]));
      if (d <= 20 && d >= -180) return BirdState(BirdMood.listening, t('listening', prayer: prayerNames[nextI]));
    }

    final fajr = times[0], isha = times[4];
    // she learned his rhythm: awake with him before Fajr / holding a lantern for the night owl
    if (life.nightOwl && isha != null && now.isAfter(isha.add(const Duration(minutes: 75))) && now.isBefore(isha.add(const Duration(minutes: 165)))) {
      return BirdState(BirdMood.idle, t('night_owl'));
    }
    if (life.fajrKeeper && fajr != null && now.isAfter(fajr.add(const Duration(minutes: -75))) && now.isBefore(fajr)) {
      return BirdState(BirdMood.idle, t('fajr_keeper'));
    }

    if (isNight(now, times, life)) {
      final start = _add(isha, life.nightOwl ? 165 : 75);
      if (start != null && now.isAfter(start) && now.isBefore(start.add(const Duration(minutes: 30)))) {
        return BirdState(BirdMood.sleepy, t('goodnight'));
      }
      return BirdState(BirdMood.sleeping, t('sleeping'));
    }

    // gently waiting: a prayer started 40+ min ago, still within its time, not logged — tracker users only
    if (trackerUsed) {
      final mask = tracker[PrayerTracker.dayKey(now)] ?? 0;
      for (var i = 0; i < 5; i++) {
        final tm = times[i];
        if (tm == null || (mask >> i) & 1 == 1) continue;
        if (now.difference(tm).inMinutes < 40) continue;
        final end = i < 4 ? times[i + 1] : tm.add(const Duration(hours: 3));
        if (end != null && now.isBefore(end)) return BirdState(BirdMood.waiting, t('waiting', prayer: prayerNames[i]));
      }
    }

    if (weather == GardenWeather.rain || weather == GardenWeather.storm) {
      return BirdState(BirdMood.idle, t(look.umbrella ? 'umbrella' : 'rain'));
    }
    if (weather == GardenWeather.dust) return BirdState(BirdMood.idle, t('dust'));
    if (weather == GardenWeather.fog) return BirdState(BirdMood.idle, t('fog'));

    // lines that belong to today, then the generic ones — rotating every 15 minutes / on every tap
    final lines = <String>[];
    if (life.isAnnivDay) lines.add(t('anniv_bubble'));
    if (life.opened <= 1 && life.first == PrayerTracker.dayKey(now)) lines.add(t('met_today'));
    if (look.scarf) lines.add(t('eid'));
    if (life.ramadanNumber > 0) lines.add(life.ramadanNumber == 1 ? t('ramadan_first') : t('ramadan_n', n: life.ramadanNumber));
    if (look.jasmine) lines.add(t('friday'));
    if (look.whiteDays && (now.hour >= 17 || now.hour < 5)) lines.add(t('whitedays'));
    if (look.butterfly) lines.add(t('butterfly'));
    if (look.shades) lines.add(t('shades'));
    final h = now.hour;
    if (h < 11) {
      lines..add(t('morning1'))..add(t('morning2'));
    } else if (h < 17) {
      lines..add(t('noon1'))..add(t('noon2'));
    } else {
      lines..add(t('eve1'))..add(t('eve2'));
    }
    return BirdState(BirdMood.idle, lines[((now.minute ~/ 15) + tap) % lines.length]);
  }
}

/// The little bird, painted with code (no assets) and animated with one controller.
/// Same size always: growth is expressed with [look] (accessories) and her world, never with size.
class BushraBird extends StatefulWidget {
  final BirdMood mood;
  final double size;
  final BirdLook look;
  const BushraBird({super.key, required this.mood, this.size = 64, this.look = BirdLook.none});

  @override
  State<BushraBird> createState() => _BushraBirdState();
}

class _BushraBirdState extends State<BushraBird> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, __) => SizedBox(
          width: widget.size,
          height: widget.size,
          child: CustomPaint(painter: _BirdPainter(widget.mood, _c.value, widget.look)),
        ),
      ),
    );
  }
}

class _BirdPainter extends CustomPainter {
  final BirdMood mood;
  final double t; // 0..1 looping every 4 s
  final BirdLook look;
  _BirdPainter(this.mood, this.t, this.look);

  static const _body = Color(0xFFFFD54F);
  static const _belly = Color(0xFFFFF3C4);
  static const _wing = Color(0xFFFFB300);
  static const _beak = Color(0xFFFF7043);
  static const _ink = Color(0xFF3E2723);

  @override
  void paint(Canvas canvas, Size s) {
    if (mood == BirdMood.away) return;
    final w = s.width;
    final tt = t * math.pi * 2;

    // vertical motion / tilt per mood
    double dy = 0, scale = 1, tilt = 0;
    switch (mood) {
      case BirdMood.idle:
        dy = math.sin(tt) * w * 0.012;
        break;
      case BirdMood.singing:
        dy = math.sin(tt * 4).abs() * -w * 0.03;
        scale = 1 + math.sin(tt * 4) * 0.025;
        break;
      case BirdMood.sleeping:
        scale = 1 + math.sin(tt) * 0.02;
        break;
      case BirdMood.sleepy:
        scale = 1 + math.sin(tt) * 0.015;
        tilt = 0.07 + math.sin(tt) * 0.04;
        break;
      case BirdMood.listening:
        tilt = 0.17 + math.sin(tt * 2) * 0.015; // head tilted, attentive
        break;
      case BirdMood.waiting:
        tilt = math.sin(tt) * 0.09; // curious sway
        dy = math.sin(tt) * w * 0.006;
        break;
      case BirdMood.happy:
        dy = -(math.sin(tt * 3).abs()) * w * 0.12;
        break;
      case BirdMood.away:
        break;
    }
    final sleepingLike = mood == BirdMood.sleeping || mood == BirdMood.sleepy;

    // ground shadow (stays on the ground while the bird hops)
    canvas.drawOval(
        Rect.fromCenter(center: Offset(w / 2, w * 0.93), width: w * (0.46 - (mood == BirdMood.happy ? dy.abs() / w * 0.5 : 0)), height: w * 0.06),
        Paint()..color = Colors.black.withValues(alpha: 0.14));

    canvas.save();
    canvas.translate(w / 2, w * 0.92);
    canvas.scale(scale);
    canvas.rotate(tilt);
    canvas.translate(-w / 2, -w * 0.92 + dy);

    // feet
    final feet = Paint()
      ..color = _beak
      ..strokeWidth = w * 0.025
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(w * 0.42, w * 0.86), Offset(w * 0.42, w * 0.93), feet);
    canvas.drawLine(Offset(w * 0.58, w * 0.86), Offset(w * 0.58, w * 0.93), feet);

    // tail
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.24, w * 0.66)
        ..lineTo(w * 0.07, w * 0.58)
        ..lineTo(w * 0.22, w * 0.76)
        ..close(),
      Paint()..color = _wing,
    );

    // body
    final body = Rect.fromCenter(center: Offset(w * 0.5, w * 0.60), width: w * 0.62, height: w * 0.56);
    canvas.drawOval(body, Paint()..color = _body);
    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.52, w * 0.68), width: w * 0.40, height: w * 0.30), Paint()..color = _belly);

    // wing
    final flap = (mood == BirdMood.happy || mood == BirdMood.singing) ? math.sin(tt * 8) * 0.25 : 0.0;
    canvas.save();
    canvas.translate(w * 0.30, w * 0.62);
    canvas.rotate(-0.3 + flap);
    canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: w * 0.26, height: w * 0.16), Paint()..color = _wing);
    canvas.restore();

    // Eid scarf (around the neck)
    if (look.scarf) {
      const red = Color(0xFFE53935);
      final neck = Path()
        ..moveTo(w * 0.28, w * 0.60)
        ..quadraticBezierTo(w * 0.5, w * 0.73, w * 0.72, w * 0.60);
      canvas.drawPath(neck, Paint()..color = red..style = PaintingStyle.stroke..strokeWidth = w * 0.075..strokeCap = StrokeCap.round);
      for (var i = 0; i < 3; i++) {
        final x = w * (0.38 + i * 0.12);
        canvas.drawCircle(Offset(x, w * (0.665 + (i == 1 ? 0.012 : 0))), w * 0.011, Paint()..color = Colors.white);
      }
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.64, w * 0.64, w * 0.07, w * 0.15), Radius.circular(w * 0.02)), Paint()..color = red);
    }

    // head tuft
    final tuft = Paint()
      ..color = _wing
      ..strokeWidth = w * 0.03
      ..strokeCap = StrokeCap.round;
    final tx = w * 0.5, ty = w * 0.33;
    canvas.drawLine(Offset(tx, ty), Offset(tx - w * 0.04, ty - w * 0.07), tuft);
    canvas.drawLine(Offset(tx, ty), Offset(tx + w * 0.01, ty - w * 0.09), tuft);
    canvas.drawLine(Offset(tx, ty), Offset(tx + w * 0.06, ty - w * 0.06), tuft);

    // Friday: a jasmine flower behind the tuft
    if (look.jasmine) {
      final c = Offset(w * 0.36, w * 0.33);
      canvas.drawOval(Rect.fromCenter(center: c.translate(-w * 0.05, w * 0.03), width: w * 0.07, height: w * 0.035), Paint()..color = const Color(0xFF66BB6A));
      for (var i = 0; i < 5; i++) {
        final a = i * math.pi * 2 / 5 - math.pi / 2;
        canvas.drawCircle(c + Offset(math.cos(a), math.sin(a)) * (w * 0.035), w * 0.03, Paint()..color = Colors.white);
        canvas.drawCircle(c + Offset(math.cos(a), math.sin(a)) * (w * 0.035), w * 0.03,
            Paint()..color = const Color(0x22000000)..style = PaintingStyle.stroke..strokeWidth = w * 0.004);
      }
      canvas.drawCircle(c, w * 0.017, Paint()..color = const Color(0xFFFFC107));
    }

    // cheeks
    final cheek = Paint()..color = const Color(0xFFFF8A65).withValues(alpha: 0.45);
    canvas.drawCircle(Offset(w * 0.35, w * 0.55), w * 0.045, cheek);
    canvas.drawCircle(Offset(w * 0.65, w * 0.55), w * 0.045, cheek);

    // butterfly position (it flies around her; her eyes follow it)
    final bfx = w * (0.5 + 0.40 * math.cos(tt));
    final bfy = w * (0.20 + 0.10 * math.sin(tt * 2));
    final gaze = look.butterfly ? (bfx > w * 0.5 ? 1.0 : -1.0) * w * 0.012 : 0.0;

    // eyes
    final blink = (t > 0.62 && t < 0.655) || (t > 0.9 && t < 0.93);
    final eyeL = Offset(w * 0.41, w * 0.47), eyeR = Offset(w * 0.59, w * 0.47);
    final stroke = Paint()
      ..color = _ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.025
      ..strokeCap = StrokeCap.round;
    void arc(Offset c, {required bool up}) {
      final r = Rect.fromCenter(center: c, width: w * 0.08, height: w * 0.06);
      canvas.drawArc(r, up ? math.pi : 0, math.pi, false, stroke);
    }

    final sleepyClosed = mood == BirdMood.sleepy && ((t * 2) % 1) < 0.62;
    if (mood == BirdMood.sleeping || sleepyClosed || blink) {
      arc(eyeL, up: false);
      arc(eyeR, up: false);
    } else if (mood == BirdMood.happy) {
      arc(eyeL, up: true);
      arc(eyeR, up: true);
    } else {
      final big = mood == BirdMood.listening ? 1.2 : 1.0;
      final off = mood == BirdMood.waiting ? Offset(w * 0.012, -w * 0.012) : Offset(gaze, 0);
      final ink = Paint()..color = _ink;
      canvas.drawCircle(eyeL + off, w * 0.035 * big, ink);
      canvas.drawCircle(eyeR + off, w * 0.035 * big, ink);
      final shine = Paint()..color = Colors.white;
      canvas.drawCircle(eyeL + off + Offset(w * 0.01, -w * 0.01), w * 0.011, shine);
      canvas.drawCircle(eyeR + off + Offset(w * 0.01, -w * 0.01), w * 0.011, shine);
    }

    // sunglasses
    if (look.shades) {
      final lens = Paint()..color = const Color(0xFF212121);
      final lw = w * 0.14, lh = w * 0.095;
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: eyeL.translate(0, w * 0.004), width: lw, height: lh), Radius.circular(w * 0.035)), lens);
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: eyeR.translate(0, w * 0.004), width: lw, height: lh), Radius.circular(w * 0.035)), lens);
      canvas.drawLine(eyeL.translate(lw / 2, 0), eyeR.translate(-lw / 2, 0), Paint()..color = const Color(0xFF212121)..strokeWidth = w * 0.02);
      final glint = Paint()..color = Colors.white.withValues(alpha: 0.55)..strokeWidth = w * 0.012..strokeCap = StrokeCap.round;
      canvas.drawLine(eyeL.translate(-lw * 0.25, -lh * 0.2), eyeL.translate(-lw * 0.05, -lh * 0.32), glint);
      canvas.drawLine(eyeR.translate(-lw * 0.25, -lh * 0.2), eyeR.translate(-lw * 0.05, -lh * 0.32), glint);
    }

    // beak
    final bx = w * 0.5, by = w * 0.55;
    var open = mood == BirdMood.singing ? (math.sin(tt * 6).abs() * w * 0.045) : 0.0;
    if (mood == BirdMood.sleepy && t > 0.30 && t < 0.50) open = math.sin((t - 0.30) / 0.20 * math.pi) * w * 0.05; // a yawn
    canvas.drawPath(Path()..moveTo(bx - w * 0.045, by)..lineTo(bx + w * 0.045, by)..lineTo(bx, by - open * 0.2)..close(), Paint()..color = _beak);
    canvas.drawPath(
      Path()
        ..moveTo(bx - w * 0.045, by)
        ..lineTo(bx + w * 0.045, by)
        ..lineTo(bx, by + w * 0.045 + open)
        ..close(),
      Paint()..color = _beak,
    );

    // umbrella worn like a little hat
    if (look.umbrella) {
      final dome = Path()
        ..moveTo(w * 0.20, w * 0.20)
        ..arcToPoint(Offset(w * 0.80, w * 0.20), radius: Radius.elliptical(w * 0.30, w * 0.17), clockwise: true)
        ..quadraticBezierTo(w * 0.70, w * 0.255, w * 0.60, w * 0.20)
        ..quadraticBezierTo(w * 0.50, w * 0.255, w * 0.40, w * 0.20)
        ..quadraticBezierTo(w * 0.30, w * 0.255, w * 0.20, w * 0.20)
        ..close();
      canvas.drawPath(dome, Paint()..color = const Color(0xFF42A5F5));
      final rib = Paint()..color = Colors.white.withValues(alpha: 0.45)..style = PaintingStyle.stroke..strokeWidth = w * 0.012;
      canvas.drawPath(Path()..moveTo(w * 0.40, w * 0.20)..quadraticBezierTo(w * 0.42, w * 0.08, w * 0.5, w * 0.035), rib);
      canvas.drawPath(Path()..moveTo(w * 0.60, w * 0.20)..quadraticBezierTo(w * 0.58, w * 0.08, w * 0.5, w * 0.035), rib);
      canvas.drawLine(Offset(w * 0.5, w * 0.20), Offset(w * 0.5, w * 0.285), Paint()..color = const Color(0xFF6D4C41)..strokeWidth = w * 0.016..strokeCap = StrokeCap.round);
    }

    // lantern hanging at her side (Ramadan / keeping the night owl company)
    if (look.lantern) {
      final lc = Offset(w * 0.865, w * 0.66);
      final glow = 0.28 + 0.10 * math.sin(tt * 2);
      canvas.drawCircle(lc, w * 0.17, Paint()..shader = RadialGradient(colors: [const Color(0xFFFFC107).withValues(alpha: glow), const Color(0x00FFC107)]).createShader(Rect.fromCircle(center: lc, radius: w * 0.17)));
      canvas.drawLine(Offset(w * 0.77, w * 0.52), Offset(w * 0.865, w * 0.585), Paint()..color = _ink..strokeWidth = w * 0.01);
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: lc, width: w * 0.095, height: w * 0.13), Radius.circular(w * 0.03)), Paint()..color = const Color(0xFFFFB300));
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: lc, width: w * 0.095, height: w * 0.13), Radius.circular(w * 0.03)),
          Paint()..color = const Color(0xFF6D4C41)..style = PaintingStyle.stroke..strokeWidth = w * 0.012);
      canvas.drawRect(Rect.fromCenter(center: lc.translate(0, -w * 0.07), width: w * 0.06, height: w * 0.018), Paint()..color = const Color(0xFF6D4C41));
      canvas.drawCircle(lc, w * 0.022, Paint()..color = const Color(0xFFFFF59D));
    }

    canvas.restore();

    // butterfly
    if (look.butterfly && !sleepingLike) {
      final flapS = (math.cos(tt * 12)).abs() * 0.85 + 0.15;
      final wing1 = Paint()..color = const Color(0xFFF48FB1);
      final wing2 = Paint()..color = const Color(0xFFCE93D8);
      canvas.drawOval(Rect.fromCenter(center: Offset(bfx - w * 0.022 * flapS, bfy), width: w * 0.05 * flapS, height: w * 0.06), wing1);
      canvas.drawOval(Rect.fromCenter(center: Offset(bfx + w * 0.022 * flapS, bfy), width: w * 0.05 * flapS, height: w * 0.06), wing2);
      canvas.drawLine(Offset(bfx, bfy - w * 0.03), Offset(bfx, bfy + w * 0.03), Paint()..color = _ink..strokeWidth = w * 0.01..strokeCap = StrokeCap.round);
    }

    // notes / zzz / sparkles / sound waves
    void text(String s, Offset o, double size, double alpha, [Color? c]) {
      final tp = TextPainter(
        text: TextSpan(text: s, style: TextStyle(fontSize: size, color: (c ?? _ink).withValues(alpha: alpha.clamp(0.0, 1.0).toDouble()))),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, o);
    }

    if (mood == BirdMood.singing) {
      for (var i = 0; i < 3; i++) {
        final p = (t * 2 + i / 3) % 1;
        text(i.isEven ? '♪' : '♫', Offset(w * (0.72 + i * 0.07), w * (0.36 - p * 0.3)), w * 0.2, 1 - p, const Color(0xFFF57C00));
      }
    } else if (mood == BirdMood.sleeping || mood == BirdMood.sleepy) {
      final n = mood == BirdMood.sleepy ? 2 : 3;
      for (var i = 0; i < n; i++) {
        final p = (t * 1 + i / n) % 1;
        text('z', Offset(w * (0.68 + i * 0.07), w * (0.34 - p * 0.28)), w * (0.12 + i * 0.05), 1 - p, const Color(0xFF5C6BC0));
      }
    } else if (mood == BirdMood.happy) {
      for (var i = 0; i < 4; i++) {
        final p = (t * 3 + i / 4) % 1;
        text('✦', Offset(w * (0.12 + i * 0.22), w * (0.25 - p * 0.18)), w * 0.14, 1 - p, const Color(0xFFFFB300));
      }
    } else if (mood == BirdMood.listening) {
      // she only listens: soft waves arriving at her ear (no worship postures are imitated)
      for (var i = 0; i < 3; i++) {
        final p = (t * 1.5 + i / 3) % 1;
        final r = w * (0.05 + 0.13 * p);
        canvas.drawArc(
          Rect.fromCircle(center: Offset(w * 0.80, w * 0.46), radius: r),
          math.pi - 0.75,
          1.5,
          false,
          Paint()
            ..color = const Color(0xFF8D6E63).withValues(alpha: (1 - p) * 0.8)
            ..style = PaintingStyle.stroke
            ..strokeWidth = w * 0.02
            ..strokeCap = StrokeCap.round,
        );
      }
    } else if (mood == BirdMood.waiting) {
      final p = (t * 1.0) % 1;
      text('…', Offset(w * 0.70, w * 0.20), w * 0.2, math.sin(p * math.pi), const Color(0xFF8D6E63));
    }
  }

  @override
  bool shouldRepaint(_BirdPainter o) => o.t != t || o.mood != mood || o.look != look;
}

/// An empty perch with a swaying leaf: she is at the mosque.
class _AwayPerch extends StatefulWidget {
  final double size;
  const _AwayPerch({super.key, required this.size});

  @override
  State<_AwayPerch> createState() => _AwayPerchState();
}

class _AwayPerchState extends State<_AwayPerch> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, __) => SizedBox(width: widget.size, height: widget.size, child: CustomPaint(painter: _PerchPainter(_c.value))),
        ),
      );
}

class _PerchPainter extends CustomPainter {
  final double t;
  _PerchPainter(this.t);

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width;
    final sway = math.sin(t * math.pi * 2) * 0.05;
    final brown = Paint()..color = const Color(0xFF8D6E63)..strokeWidth = w * 0.045..strokeCap = StrokeCap.round;
    canvas.save();
    canvas.translate(w * 0.5, w * 0.80);
    canvas.rotate(sway * 0.4);
    canvas.drawLine(Offset(-w * 0.38, 0), Offset(w * 0.38, 0), brown);
    canvas.restore();
    // a leaf that sways
    canvas.save();
    canvas.translate(w * 0.62, w * 0.78);
    canvas.rotate(-0.5 + sway * 2);
    canvas.drawOval(Rect.fromLTWH(0, -w * 0.12, w * 0.10, w * 0.17), Paint()..color = const Color(0xFF66BB6A));
    canvas.restore();
    // a small mosque glimmer above, fading in and out
    final a = (math.sin(t * math.pi * 2) * 0.5 + 0.5);
    final tp = TextPainter(
      text: TextSpan(text: '🕌', style: TextStyle(fontSize: w * 0.30, color: Colors.black.withValues(alpha: 0.35 + 0.65 * a))),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(w * 0.5 - tp.width / 2, w * 0.28 - tp.height / 2));
  }

  @override
  bool shouldRepaint(_PerchPainter o) => o.t != t;
}

/// Bird + speech bubble that works out its own mood (clock, prayer times, tracker, weather, her
/// memory of the user). Tap → a friendly line (or her gift) · long-press → rename her.
class BushraCompanion extends StatefulWidget {
  final double size;
  final bool showBubble;
  final GardenWeather? weather; // null → she finds out the weather herself
  final List<String> prayerNames;
  const BushraCompanion({
    super.key,
    required this.prayerNames,
    this.size = 60,
    this.showBubble = true,
    this.weather,
  });

  @override
  State<BushraCompanion> createState() => _BushraCompanionState();
}

class _BushraCompanionState extends State<BushraCompanion> with WidgetsBindingObserver {
  static bool _sceneGuard = false; // one welcome/anniversary scene per app run

  final BushraLifeStore _life = BushraLifeStore.instance;
  Timer? _timer;
  BirdState _state = const BirdState(BirdMood.idle, '');
  BirdLook _look = BirdLook.none;
  String _name = 'بشرى';
  List<DateTime?> _times = List.filled(5, null);
  Map<String, int> _tracker = {};
  bool _used = false;
  int _tap = 0;
  bool _nearAdhan = false;
  WeatherNow? _ownWeather;

  String get _lang => Localizations.localeOf(context).languageCode;
  GardenWeather? get _weatherKind => widget.weather ?? _ownWeather?.kind;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    BushraEvents.celebrate.addListener(_recompute);
    _life.addListener(_recompute);
    WidgetsBinding.instance.addPostFrameCallback((_) => _refresh());
    _startTimer();
  }

  void _startTimer({bool nearAdhan = false}) {
    _timer?.cancel();
    // Mood only needs a decision once per minute; near the adhan (±2.5 min) every 10 s.
    _timer = Timer.periodic(nearAdhan ? const Duration(seconds: 10) : const Duration(minutes: 1), (_) => _recompute());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive || state == AppLifecycleState.detached) {
      _timer?.cancel();
      _timer = null;
    } else if (state == AppLifecycleState.resumed) {
      _refresh();
      if (_timer == null) _startTimer();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    BushraEvents.celebrate.removeListener(_recompute);
    _life.removeListener(_recompute);
    _timer?.cancel();
    super.dispose();
  }

  @override
  void didUpdateWidget(BushraCompanion old) {
    super.didUpdateWidget(old);
    if (old.weather != widget.weather) _recompute();
  }

  DateTime? _parse(String raw) {
    final m = RegExp(r'(\d{1,2}):(\d{2})').firstMatch(raw);
    if (m == null) return null;
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day, int.parse(m.group(1)!), int.parse(m.group(2)!));
  }

  Future<void> _loadWeather() async {
    if (widget.weather != null || _ownWeather != null) return;
    try {
      final loc = await LocationService().resolve(allowGps: false);
      final w = await WeatherService.instance.current(loc.lat, loc.lng);
      if (w != null && mounted) {
        _ownWeather = w;
        _recompute();
      }
    } catch (_) {}
  }

  Future<void> _refresh() async {
    _name = await BushraPrefs.nameFor(_lang);
    await _life.init();
    _tracker = await PrayerTracker.load();
    _used = (await SharedPreferences.getInstance()).getBool('tracker_used') ?? false;
    final model = await PrayerRepository().getTodayPrayerTimes(skipLocationFetch: true);
    if (model != null) {
      final x = model.timings;
      _times = [_parse(x.fajr), _parse(x.dhuhr), _parse(x.asr), _parse(x.maghrib), _parse(x.isha)];
    }
    _recompute();
    _loadWeather();
    _maybeScenes();
  }

  /// The welcome-back / anniversary scenes (only once per app run, only on the card with the bubble).
  void _maybeScenes() {
    if (!mounted || !widget.showBubble || _sceneGuard) return;
    if (_life.returnScenePending) {
      _sceneGuard = true;
      final gap = _life.takeReturnScene();
      _life.openPending().then((ids) {
        if (mounted && ids.isNotEmpty) showGiftSheet(context, ids: ids, welcome: gap > 0, name: _name);
      });
    } else if (_life.annivPendingYears > 0) {
      _sceneGuard = true;
      final y = _life.takeAnniversary();
      showAnniversarySheet(context, years: y, name: _name);
    }
  }

  void _recompute() {
    if (!mounted) return;
    _life.tick();
    final now = DateTime.now();
    final night = BushraBrain.isNight(now, _times, _life);
    final kind = _weatherKind;
    final look = BirdLook.compute(
      now: now,
      sleeping: night,
      night: night,
      nightOwlUp: _life.nightOwl && !night && now.hour >= 20,
      weather: kind,
      tempC: _ownWeather?.tempC,
    );
    final s = BushraBrain.decide(
      now: now,
      times: _times,
      tracker: _tracker,
      trackerUsed: _used,
      name: _name,
      prayerNames: widget.prayerNames,
      s: BushraStrings.of(_lang),
      life: _life,
      look: look,
      celebrateAt: BushraEvents.celebrate.value,
      weather: kind,
      tap: _tap,
    );
    if (BushraEvents.celebrate.value != null && s.mood == BirdMood.happy) {
      PrayerTracker.load().then((m) => _tracker = m); // reload the log so the next decision is up to date
    }
    setState(() {
      _state = s;
      _look = (s.mood == BirdMood.sleeping || s.mood == BirdMood.sleepy)
          ? BirdLook(lantern: look.lantern, scarf: look.scarf, jasmine: look.jasmine, whiteDays: look.whiteDays)
          : look;
    });

    // near an adhan → 10-second ticks, otherwise 1-minute ticks (restart only when it changes)
    final nearAdhan = _times.any((t) => t != null && t.difference(now).inSeconds.abs() < 150);
    if (_timer != null && nearAdhan != _nearAdhan) {
      _nearAdhan = nearAdhan;
      _startTimer(nearAdhan: nearAdhan);
    }
  }

  Future<void> _rename() async {
    final ar = _lang == 'ar';
    final c = TextEditingController(text: _name);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ar ? 'اسم الطائر' : 'Bird name'),
        content: TextField(controller: c, maxLength: 14, autofocus: true),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(ar ? 'إلغاء' : 'Cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(ar ? 'حفظ' : 'Save')),
        ],
      ),
    );
    if (ok == true && c.text.trim().isNotEmpty) {
      await BushraPrefs.setName(c.text);
      await _refresh();
    }
  }

  Future<void> _openGifts() async {
    final ids = await _life.openPending();
    if (mounted && ids.isNotEmpty) showGiftSheet(context, ids: ids, welcome: false, name: _name);
  }

  void _onTap() {
    HapticFeedback.selectionClick();
    if (_life.hasPending) {
      _openGifts();
      return;
    }
    _tap++;
    _recompute();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final away = _state.mood == BirdMood.away;
    final bird = GestureDetector(
      onTap: _onTap,
      onLongPress: _rename,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 700),
        switchInCurve: Curves.easeOutBack,
        transitionBuilder: (child, a) => FadeTransition(
          opacity: a,
          child: SlideTransition(position: Tween(begin: const Offset(0.9, -0.5), end: Offset.zero).animate(a), child: child),
        ),
        child: away
            ? _AwayPerch(key: const ValueKey('away'), size: widget.size)
            : BushraBird(key: const ValueKey('bird'), mood: _state.mood, size: widget.size, look: _look),
      ),
    );
    if (!widget.showBubble) return bird;
    return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
      bird,
      const SizedBox(width: 6),
      Expanded(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          child: Container(
            key: ValueKey(_state.message),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: cs.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: cs.outlineVariant),
            ),
            child: Text(_state.message, style: const TextStyle(fontSize: 12.5, height: 1.35)),
          ),
        ),
      ),
      const SizedBox(width: 4),
      if (_life.hasPending)
        _GiftButton(onTap: _openGifts)
      else
        IconButton(
          visualDensity: VisualDensity.compact,
          icon: Icon(Icons.auto_stories_rounded, color: cs.onSurfaceVariant),
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BushraJournalScreen(name: _name))),
        ),
    ]);
  }
}

class _GiftButton extends StatefulWidget {
  final VoidCallback onTap;
  const _GiftButton({required this.onTap});

  @override
  State<_GiftButton> createState() => _GiftButtonState();
}

class _GiftButtonState extends State<_GiftButton> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ScaleTransition(
        scale: Tween(begin: 0.9, end: 1.12).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut)),
        child: IconButton(
          visualDensity: VisualDensity.compact,
          onPressed: widget.onTap,
          icon: const Text('🎁', style: TextStyle(fontSize: 24)),
        ),
      );
}
