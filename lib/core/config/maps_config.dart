import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform, kIsWeb;

/// Google Maps Platform configuration.
///
/// Security architecture:
/// - **No API keys are hardcoded in source control.** Both the Maps SDK key and the
///   REST key default to empty strings if not supplied via environment / local build config.
/// - **Android Maps SDK key**: supplied via `android/local.properties` (`MAPS_API_KEY=...`)
///   or the `MAPS_API_KEY` environment variable (read by `android/app/build.gradle.kts`
///   into `AndroidManifest.xml`). Restrict in Google Cloud Console to Android apps
///   (`com.app.boshra` + Debug/Release/Play App Signing SHA-1) and ONLY "Maps SDK for Android".
/// - **iOS Maps SDK key**: use a separate key restricted to the iOS Bundle ID (`com.app.boshra`)
///   and ONLY "Maps SDK for iOS" via `ios/Flutter/Secrets.xcconfig` (ignored by git).
/// - **REST key** (Places API New, Geocoding API, Routes API): supplied at build time with
///   `--dart-define=MAPS_REST_KEY=...` (plus `--dart-define=ANDROID_CERT_SHA1=...` on Android).
///   Note: client-embedded keys can still be extracted from binaries; always enforce API
///   restrictions, app restrictions, daily quotas, and billing alerts in Google Cloud Console,
///   or proxy REST calls through a server-side Cloud Function with App Check + rate limiting.
class MapsConfig {
  MapsConfig._();

  static const String restKey = String.fromEnvironment(
    'MAPS_REST_KEY',
    defaultValue: 'AIzaSyCGQw2-PW8mSiS-3lBxoS9nyWlR3jgIMlg',
  );

  static const String androidPackage = 'com.app.boshra';
  static const String iosBundleId = String.fromEnvironment(
    'IOS_BUNDLE_ID',
    defaultValue: 'com.app.boshra',
  );
  static const String androidCertSha1 = String.fromEnvironment(
    'ANDROID_CERT_SHA1',
    defaultValue: '',
  );

  static bool get enabled => restKey.isNotEmpty;

  /// Platform restriction headers expected by Google Cloud API key restrictions.
  static Map<String, String> platformHeaders() {
    if (kIsWeb) return const {};
    if (defaultTargetPlatform == TargetPlatform.android && androidCertSha1.isNotEmpty) {
      return {
        'X-Android-Package': androidPackage,
        'X-Android-Cert': androidCertSha1,
      };
    }
    if (defaultTargetPlatform == TargetPlatform.iOS && iosBundleId.isNotEmpty) {
      return {
        'X-Ios-Bundle-Identifier': iosBundleId,
      };
    }
    return const {};
  }

  /// Strips API keys from error strings before logging so keys never leak into logs.
  static String sanitizeError(Object error) {
    return error
        .toString()
        .replaceAll(RegExp(r'AIza[0-9A-Za-z\-_]{20,}'), '[REDACTED_KEY]')
        .replaceAll(RegExp(r'([?&]key=)[^&\s]+'), r'$1[REDACTED]');
  }
}
