import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_services.dart';

/// Sends the screen view to Datadog on `initState`, like OPTX screens do via
/// `AnalyticsService().sendCurrentPage(...)`.
mixin TrackedScreenMixin<T extends StatefulWidget> on State<T> {
  String get screenName;

  @override
  void initState() {
    super.initState();
    AnalyticsService().sendCurrentPage(screenName);
  }

  void track(String event, [Map<String, Object>? extra]) {
    AnalyticsService().sendEvent(
      event,
      parameters: <String, Object>{
        ...AnalyticsService().getAnalyticsParams(page: screenName),
        ...?extra,
      },
    );
  }
}
