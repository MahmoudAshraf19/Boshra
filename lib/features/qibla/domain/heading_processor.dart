class HeadingProcessor {
  double? _lastHeading;

  /// Smoothing factor (0.0 to 1.0). Lower is smoother, higher is faster.
  final double alpha;

  /// Dead zone in degrees to suppress micro-jitter.
  final double deadZone;

  HeadingProcessor({this.alpha = 0.15, this.deadZone = 1.0});

  /// Resets the internal filter state (e.g. on sensor pause/restart).
  void reset() {
    _lastHeading = null;
  }

  /// Normalizes any finite angle to `[0, 360)`.
  static double normalize(double angle) {
    if (!angle.isFinite) return 0.0;
    return (angle % 360.0 + 360.0) % 360.0;
  }

  /// Smooths [newHeading] using a circular low-pass filter without 359°↔0° jumps.
  double smoothHeading(double newHeading) {
    if (!newHeading.isFinite) {
      return _lastHeading ?? 0.0;
    }

    final normalized = normalize(newHeading);
    if (_lastHeading == null) {
      _lastHeading = normalized;
      return normalized;
    }

    // Shortest signed angular difference in (-180, 180]
    double diff = normalized - _lastHeading!;
    if (diff > 180.0) {
      diff -= 360.0;
    } else if (diff < -180.0) {
      diff += 360.0;
    }

    if (diff.abs() < deadZone) {
      return _lastHeading!;
    }

    final smoothed = normalize(_lastHeading! + (alpha * diff));
    _lastHeading = smoothed;
    return smoothed;
  }

  /// Relative angle `[0, 360)` needed to rotate the compass arrow.
  /// `0°` means the device is pointing directly toward the Qibla.
  double calculateRelativeBearing(double qiblaBearing, double heading) {
    if (!qiblaBearing.isFinite || !heading.isFinite) return 0.0;
    return normalize(qiblaBearing - heading);
  }
}
