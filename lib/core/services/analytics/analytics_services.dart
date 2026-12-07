import 'package:flutter/foundation.dart';
import 'package:optx_datadog_demo/data/logger/app_logger.dart';

/// Mirrors OPTX `AnalyticsService` (Firebase calls removed) so every event and
/// screen view goes through [AppLogger] exactly like the main app.
class AnalyticsService {
  static final AnalyticsService _analyticsService = AnalyticsService._();
  factory AnalyticsService() => _analyticsService;
  AnalyticsService._();

  static const String EVENT_PAGE = 'EVENT_PAGE';

  /// In-app history shown on the Event Log screen.
  static final ValueNotifier<List<String>> history =
      ValueNotifier<List<String>>(<String>[]);

  Map<String, Object> getAnalyticsParams({String? page}) {
    final Map<String, Object> params = <String, Object>{};
    if (page != null) {
      params[EVENT_PAGE] = page;
    }
    return params;
  }

  Future<void> sendEvent(
    String event, {
    Map<String, Object>? parameters,
  }) async {
    final Map<String, Object> attrs = parameters ?? getAnalyticsParams();
    AppLogger().sendEvent(event, attrs);
    _record('EVENT', '$event $attrs');
  }

  Future<void> sendCustomAction(
    String name, {
    Map<String, Object?>? parameters,
  }) async {
    final Map<String, Object?> attrs = parameters ?? <String, Object?>{};
    AppLogger().sendCustomAction(name, attrs);
    _record('ACTION', '$name $attrs');
  }

  Future<void> sendCurrentPage(String currentPage) async {
    AppLogger().setPageView(currentPage, getAnalyticsParams());
    _record('VIEW', currentPage);
  }

  Future<void> sendProperty(String name, String value) async {
    AppLogger().setAttribute(name, value);
    _record('ATTR', '$name=$value');
  }

  void _record(String type, String message) {
    final String line =
        '${DateTime.now().toIso8601String().substring(11, 19)} [$type] $message';
    debugPrint('[Datadog] $line');
    history.value = <String>[line, ...history.value.take(199)];
  }
}
