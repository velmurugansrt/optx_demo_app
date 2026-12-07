import 'dart:async';

import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_events.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_services.dart';
import 'package:optx_datadog_demo/data/repositories/demo_repository.dart';
import 'package:optx_datadog_demo/presentation/widgets/demo_scaffold.dart';
import 'package:optx_datadog_demo/presentation/widgets/tracked_screen.dart';

/// Triggers the error paths wired in [AppLogger.errorLog] and HTTP tracking.
class ErrorLabScreen extends StatefulWidget {
  const ErrorLabScreen({super.key});

  @override
  State<ErrorLabScreen> createState() => _ErrorLabScreenState();
}

class _ErrorLabScreenState extends State<ErrorLabScreen>
    with TrackedScreenMixin {
  bool _brokenWidget = false;

  @override
  String get screenName => AnalyticsEvents.ERROR_LAB_SCREEN;

  void _trigger(String kind) =>
      track(AnalyticsEvents.ERROR_LAB_TRIGGER, <String, Object>{'kind': kind});

  void _snack(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Error Lab',
      screenName: screenName,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          _Action(
            title: 'Uncaught async exception',
            subtitle: 'PlatformDispatcher.onError → rum.addErrorInfo',
            onTap: () {
              _trigger('uncaught_async');
              Future<void>.delayed(
                Duration.zero,
                () => throw StateError('Demo uncaught async error'),
              );
            },
          ),
          _Action(
            title: 'Flutter framework error',
            subtitle: 'FlutterError.onError → rum.handleFlutterError',
            onTap: () {
              _trigger('flutter_error');
              setState(() => _brokenWidget = true);
            },
          ),
          if (_brokenWidget) const _BrokenWidget(),
          _Action(
            title: 'HTTP 404',
            subtitle: 'GET /this-endpoint-does-not-exist (RUM resource error)',
            onTap: () async {
              _trigger('http_404');
              try {
                await DemoRepository.instance.callBrokenEndpoint();
              } catch (e) {
                if (mounted) _snack(e.toString());
              }
            },
          ),
          _Action(
            title: 'Custom action',
            subtitle: 'AppLogger().sendCustomAction("demo_custom_action")',
            onTap: () {
              _trigger('custom_action');
              AnalyticsService().sendCustomAction(
                'demo_custom_action',
                parameters: <String, Object?>{'source': screenName},
              );
              _snack('Custom action sent');
            },
          ),
          _Action(
            title: 'Reset broken widget',
            subtitle: 'Hide the overflowing widget again',
            onTap: () => setState(() => _brokenWidget = false),
          ),
        ],
      ),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.play_arrow),
      onTap: onTap,
    ),
  );
}

/// Overflows on purpose so Flutter reports a RenderFlex overflow error.
class _BrokenWidget extends StatelessWidget {
  const _BrokenWidget();

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 100,
    child: Row(
      children: List<Widget>.generate(
        10,
        (int i) => const SizedBox(width: 50, child: Icon(Icons.bug_report)),
      ),
    ),
  );
}
