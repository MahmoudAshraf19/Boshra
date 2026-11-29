import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';

/// The "feel" of the tasbih. [level]: 0 off · 1 soft · 2 strong.
///   tick  – every bead
///   lap   – the 33rd bead (a clear double pulse)
///   done  – a round is complete (long, rising triple pulse)
class TsbHaptics {
  TsbHaptics._();

  static bool? _has;

  static Future<void> init() async {
    try {
      _has = await Vibration.hasVibrator();
    } catch (_) {
      _has = false;
    }
  }

  static void tick(int level) {
    if (level <= 0) return;
    if (_has == true) {
      Vibration.vibrate(duration: level == 1 ? 9 : 16, amplitude: level == 1 ? 28 : 85);
    } else {
      level == 1 ? HapticFeedback.selectionClick() : HapticFeedback.lightImpact();
    }
  }

  static void lap(int level) {
    if (level <= 0) return;
    if (_has == true) {
      Vibration.vibrate(duration: 34, amplitude: level == 1 ? 90 : 170);
      Future<void>.delayed(const Duration(milliseconds: 110), () {
        Vibration.vibrate(duration: 26, amplitude: level == 1 ? 60 : 120);
      });
    } else {
      HapticFeedback.mediumImpact();
    }
  }

  static void done(int level) {
    if (level <= 0) return;
    if (_has == true) {
      Vibration.vibrate(duration: 40, amplitude: level == 1 ? 80 : 140);
      Future<void>.delayed(const Duration(milliseconds: 150), () {
        Vibration.vibrate(duration: 55, amplitude: level == 1 ? 120 : 200);
      });
      Future<void>.delayed(const Duration(milliseconds: 340), () {
        Vibration.vibrate(duration: 140, amplitude: level == 1 ? 160 : 255);
      });
    } else {
      HapticFeedback.heavyImpact();
      Future<void>.delayed(const Duration(milliseconds: 160), HapticFeedback.mediumImpact);
      Future<void>.delayed(const Duration(milliseconds: 340), HapticFeedback.heavyImpact);
    }
  }
}
