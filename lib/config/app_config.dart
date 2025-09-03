class AppConfig {
  static const String appName = 'PlantCure';
  static const String appVersion = '1.0.0';
  static const String apiBaseUrl = 'http://192.168.30.117:5000';

  // API Endpoints
  static const String predictEndpoint = '/predict';
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';

  // App Constants
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const List<String> supportedImageFormats = ['jpg', 'jpeg', 'png'];

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 300);
  static const Duration mediumAnimation = Duration(milliseconds: 500);
  static const Duration longAnimation = Duration(milliseconds: 800);
}
