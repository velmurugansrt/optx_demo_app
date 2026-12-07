/// Demo replacement for `optx/core/config/app_config.dart`.
/// Datadog values come from `--dart-define-from-file=config/datadog.dev.json`.
class AppConfig {
  AppConfig._();

  static const String ddApplicationId = 'd4ffd695-6b61-4685-b985-814a2e763fbf';
  static const String ddClientToken = 'pubb171f74a32ea8cffe536248dcd9502a9';

  static const String apiBaseUrl = 'https://jsonplaceholder.typicode.com';
}
