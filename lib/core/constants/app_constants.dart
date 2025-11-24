class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Split Wise';
  static const String appVersion = '1.0.0';

  // Storage Keys
  static const String keyAccessToken = 'ACCESS_TOKEN';
  static const String keyRefreshToken = 'REFRESH_TOKEN';
  static const String keyUserId = 'USER_ID';
  static const String keyUserEmail = 'USER_EMAIL';
  static const String keyIsFirstTime = 'IS_FIRST_TIME';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;

  // Date Formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String dateTimeFormat = 'dd/MM/yyyy HH:mm';
  static const String timeFormat = 'HH:mm';

  // Splash
  static const int splashDuration = 2; // seconds
}
