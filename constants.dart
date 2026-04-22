class AppConstants {
  AppConstants._();

  static const String appName    = 'Vexora';
  static const String appVersion = '1.0.0';

  // Hive box names
  static const String favoritesBox = 'favorites';
  static const String settingsBox  = 'settings';

  // Settings keys
  static const String keyTheme          = 'theme';
  static const String keyAutoPlay       = 'auto_play';
  static const String keyDefaultQuality = 'default_quality';
  static const String keyLanguage       = 'language';

  // Demo stream (publicly available HLS test stream)
  static const String demoStreamUrl =
      'https://demo.unified-streaming.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8';

  // Category IDs
  static const String catAll        = 'all';
  static const String catFootball   = 'football';
  static const String catSports     = 'sports';
  static const String catBasketball = 'basketball';
  static const String catTennis     = 'tennis';
  static const String catMotorsport = 'motorsport';
}
