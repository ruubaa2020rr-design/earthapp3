/// Application-wide constants.
///
/// When the backend team is ready, update [baseUrl] and any other
/// API-related values here — one single place to configure.
class AppConstants {
  AppConstants._(); // prevent instantiation

  // ── API Configuration ──────────────────────────────────────────────
  /// Change this to the real backend URL when available.
  static const String baseUrl = 'https://api.erth.example.com';

  /// Default timeout for HTTP requests (in seconds).
  static const int connectionTimeout = 30;
  static const int receiveTimeout = 30;

  // ── App Info ────────────────────────────────────────────────────────
  static const String appName = 'إرث';
  static const String appNameEn = 'Erth';
  static const String appTagline =
      'Securely manage\nyour digital assets for\nthe future';
}
