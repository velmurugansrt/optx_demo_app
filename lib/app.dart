import 'package:datadog_session_replay/datadog_session_replay.dart';
import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/data/logger/app_logger.dart';
import 'package:optx_datadog_demo/presentation/routes.dart';

class DemoApp extends StatelessWidget {
  DemoApp({super.key});

  final GlobalKey<State<StatefulWidget>> captureKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    // Same wrapping as OPTX `optx_app.dart`.
    return AppLogger.rum != null && DatadogSessionReplay.instance != null
        ? SessionReplayCapture(
            key: captureKey,
            rum: AppLogger.rum!,
            sessionReplay: DatadogSessionReplay.instance!,
            child: const _MaterialApp(),
          )
        : const _MaterialApp();
  }
}

class _MaterialApp extends StatelessWidget {
  const _MaterialApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OPTX Datadog Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
      ),
      navigatorObservers: <NavigatorObserver>[AppLogger().routeObserver],
      initialRoute: AppRoutes.HOME,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
