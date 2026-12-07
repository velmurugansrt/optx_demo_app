import 'dart:ui';

import 'package:datadog_flutter_plugin/datadog_flutter_plugin.dart';
import 'package:datadog_session_replay/datadog_session_replay.dart';
import 'package:datadog_tracking_http_client/datadog_tracking_http_client.dart';
import 'package:flutter/foundation.dart';
import 'package:optx_datadog_demo/core/config/app_config.dart';
import 'package:optx_datadog_demo/data/store/app_store.dart';

/// Copy of OPTX `lib/data/logger/app_logger.dart`. Behaviour is kept identical;
/// only credentials/env come from [AppConfig] instead of hard-coded constants.
class AppLogger {
  static final AppLogger _appLogger = AppLogger._();
  factory AppLogger() => _appLogger;
  AppLogger._();

  static const String D_ENV = 'dev';
  static const String P_ENV = 'prod';
  static const DatadogSite SITE = DatadogSite.us3;
  static final DatadogSdk ddsdk = DatadogSdk.instance;
  static DatadogConfiguration configuration =
      DatadogConfiguration(
        site: DatadogSite.us3,
        nativeCrashReportEnabled: true,
        loggingConfiguration: DatadogLoggingConfiguration(),
        clientToken: AppConfig.ddClientToken,
        env: 'dev',
        firstPartyHosts: <String>['optx.com'],
        rumConfiguration: DatadogRumConfiguration(
          applicationId: AppConfig.ddApplicationId,
        ),
        service: 'optx-mobile',
      )..enableSessionReplay(
        DatadogSessionReplayConfiguration(
          textAndInputPrivacyLevel:
              TextAndInputPrivacyLevel.maskSensitiveInputs,
          touchPrivacyLevel: TouchPrivacyLevel.show,
          replaySampleRate: 100,
        ),
      );
  static const TrackingConsent trackingConsent = TrackingConsent.granted;
  DatadogNavigationObserver get routeObserver =>
      DatadogNavigationObserver(datadogSdk: ddsdk);

  static DatadogRum? rum;
  Future<void> init() async {
    errorLog();
    httpLog();
    await DatadogSdk.instance.initialize(
      configuration,
      TrackingConsent.granted,
    );
    rum = ddsdk.rum!;
  }

  void httpLog() {
    configuration..enableHttpTracking();
  }

  void errorLog() {
    final FlutterExceptionHandler? originalOnError = FlutterError.onError;
    FlutterError.onError = (FlutterErrorDetails details) {
      DatadogSdk.instance.rum?.handleFlutterError(details);
      originalOnError?.call(details);
    };
    final ErrorCallback? platformOriginalOnError =
        PlatformDispatcher.instance.onError;
    PlatformDispatcher.instance.onError = (Object e, StackTrace st) {
      DatadogSdk.instance.rum?.addErrorInfo(
        e.toString(),
        RumErrorSource.source,
        stackTrace: st,
      );
      return platformOriginalOnError?.call(e, st) ?? false;
    };
  }

  void setAttribute(String key, String value) {
    if (rum != null) {
      rum!.addAttribute(key, value);
    }
  }

  void setUserInfo() {
    DatadogSdk.instance.setUserInfo(
      id: AppStore().getUserID(),
      name: AppStore().getUser().fullName,
      extraInfo: {'client_name': AppStore().getUser().propertyName},
    );
  }

  void sendEvent(String event, Map<String, Object?> attributes) {
    if (rum != null) {
      rum!.addAction(RumActionType.tap, event, attributes);
    }
  }

  void sendCustomAction(String name, Map<String, Object?> attributes) {
    if (rum != null) {
      rum!.addAction(RumActionType.custom, name, attributes);
    }
  }

  void setPageView(String name, Map<String, Object?>? attributes) {
    if (rum != null) {
      if (attributes != null) {
        rum?.startView(name, name, attributes);
      } else {
        rum?.startView(name, name);
      }
    }
  }

  void stopPageView() {
    if (rum != null) {
      rum?.stopSession();
    }
  }
}
