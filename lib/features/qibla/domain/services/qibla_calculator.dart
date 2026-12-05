import 'dart:math' as math;

class QiblaCalculator {
  // Kaaba coordinates (Masjid al-Haram, Makkah)
  static const double kaabaLatitude = 21.422487;
  static const double kaabaLongitude = 39.826206;

  /// Validates that [latitude] and [longitude] are finite and within WGS-84 bounds.
  static bool isValidCoordinate(double latitude, double longitude) {
    if (!latitude.isFinite || !longitude.isFinite) return false;
    return latitude >= -90.0 &&
        latitude <= 90.0 &&
        longitude >= -180.0 &&
        longitude <= 180.0;
  }

  /// Calculates the Great-Circle Initial Bearing (in degrees, `[0, 360)`) from True North
  /// from ([latitude], [longitude]) to the Kaaba.
  /// Throws [ArgumentError] if coordinates are invalid (`NaN`, `Infinity`, or out of bounds).
  double calculateBearing({
    required double latitude,
    required double longitude,
  }) {
    if (!isValidCoordinate(latitude, longitude)) {
      throw ArgumentError(
        'Invalid coordinates: lat=$latitude, lon=$longitude',
      );
    }

    // If essentially at the Kaaba itself, return 0° cleanly.
    if ((latitude - kaabaLatitude).abs() < 1e-6 &&
        (longitude - kaabaLongitude).abs() < 1e-6) {
      return 0.0;
    }

    final double lat1 = _toRadians(latitude);
    final double lon1 = _toRadians(longitude);
    final double lat2 = _toRadians(kaabaLatitude);
    final double lon2 = _toRadians(kaabaLongitude);

    final double dLon = lon2 - lon1;

    final double y = math.sin(dLon) * math.cos(lat2);
    final double x = math.cos(lat1) * math.sin(lat2) -
        math.sin(lat1) * math.cos(lat2) * math.cos(dLon);

    final double bearingRad = math.atan2(y, x);
    double bearingDeg = _toDegrees(bearingRad);
    bearingDeg = (bearingDeg % 360.0 + 360.0) % 360.0;
    if (!bearingDeg.isFinite) return 0.0;
    return bearingDeg;
  }

  /// Formats coordinates with proper N/S and E/W hemispheres.
  static String formatCoordinates(double latitude, double longitude) {
    final ns = latitude >= 0 ? 'N' : 'S';
    final ew = longitude >= 0 ? 'E' : 'W';
    return '${latitude.abs().toStringAsFixed(4)}° $ns · ${longitude.abs().toStringAsFixed(4)}° $ew';
  }

  double _toRadians(double degrees) => degrees * (math.pi / 180.0);
  double _toDegrees(double radians) => radians * (180.0 / math.pi);
}
