// lib/core/constants/app_constants.dart

class AppConstants {
  // Private constructor to prevent instantiation
  AppConstants._();

  // App Information
  static const String appName = 'BiteBox';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Food Delivery App';

  // Animation Durations
  static const Duration splashDuration = Duration(milliseconds: 2800);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration transitionDuration = Duration(milliseconds: 500);

  // API Endpoints (will be used later)
  static const String baseUrl = 'https://api.bitebox.com/v1';
  static const String apiKey = 'your_api_key_here';

  // SharedPreferences Keys
  static const String prefOnboardingSeen = 'onboarding_seen';
  static const String prefUserToken = 'user_token';
  static const String prefUserId = 'user_id';
  static const String prefDarkMode = 'dark_mode';

  // Pagination
  static const int pageSize = 10;
  static const int maxRecentSearches = 5;

  // Delivery
  static const double deliveryFee = 2.99;
  static const double freeDeliveryThreshold = 30.00;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 20;
  static const int maxPhoneLength = 15;
}