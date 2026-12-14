class AppConstants {
  const AppConstants._();

  static const String appName = 'Sb Relax And Travel Seller';

  // Network timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Supported locales
  static const String defaultLocale = 'en';
  static const String arabicLocale = 'ar';
  static const String languageHeader = 'X-App-Language';

  // Secure storage keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';

  // Local storage (SharedPreferences) keys
  static const String userDataKey = 'user_data';
  static const String isLoggedInKey = 'is_logged_in';
  static const String userRoleKey = 'user_role';
  static const String localeKey = 'app_locale';
}
