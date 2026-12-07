import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart';
import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/app.dart';
import 'package:optx_datadog_demo/data/logger/app_logger.dart';

/// Startup order mirrors OPTX `main.dart` + `injections.dart`:
/// `AppLogger().init()` first, then `DatadogSdk.runApp(...)`.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await AppLogger().init();
  } catch (e, st) {
    debugPrint('[Datadog] AppLogger init failed: $e\n$st');
  }
  await DatadogSdk.runApp(
    AppLogger.configuration,
    AppLogger.trackingConsent,
    () async {
      runApp(DemoApp());
    },
  );
}
