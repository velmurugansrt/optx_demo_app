import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/core/config/app_config.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_events.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_services.dart';
import 'package:optx_datadog_demo/data/logger/app_logger.dart';
import 'package:optx_datadog_demo/data/store/app_store.dart';
import 'package:optx_datadog_demo/presentation/widgets/demo_scaffold.dart';
import 'package:optx_datadog_demo/presentation/widgets/tracked_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with TrackedScreenMixin {
  bool _notifications = true;
  bool _darkPreview = false;

  @override
  String get screenName => AnalyticsEvents.SETTINGS_SCREEN;

  void _snack(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Settings',
      screenName: screenName,
      body: ListView(
        children: <Widget>[
          SwitchListTile(
            title: const Text('Notifications'),
            value: _notifications,
            onChanged: (bool v) {
              setState(() => _notifications = v);
              track(AnalyticsEvents.SETTINGS_TOGGLE, <String, Object>{
                'setting': 'notifications',
                'value': v,
              });
            },
          ),
          SwitchListTile(
            title: const Text('Dark preview'),
            value: _darkPreview,
            onChanged: (bool v) {
              setState(() => _darkPreview = v);
              track(AnalyticsEvents.SETTINGS_TOGGLE, <String, Object>{
                'setting': 'dark_preview',
                'value': v,
              });
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('AppLogger().setUserInfo()'),
            subtitle: Text(
              '${AppStore().getUserID()} • '
              '${AppStore().getUser().fullName}',
            ),
            onTap: () {
              AppLogger().setUserInfo();
              track(AnalyticsEvents.SETTINGS_SET_USER);
              _snack('User info sent to Datadog');
            },
          ),
          ListTile(
            leading: const Icon(Icons.label),
            title: const Text('AppLogger().setAttribute()'),
            subtitle: const Text('DEPARTMENT_NAME = Demo Department'),
            onTap: () {
              AnalyticsService().sendProperty(
                'DEPARTMENT_NAME',
                'Demo Department',
              );
              track(AnalyticsEvents.SETTINGS_SET_ATTRIBUTE);
              _snack('Attribute set');
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('AppLogger().stopPageView()'),
            subtitle: const Text(
              'Same call OPTX makes on logout '
              '(stops the RUM session)',
            ),
            onTap: () {
              track(AnalyticsEvents.SETTINGS_STOP_SESSION);
              AppLogger().stopPageView();
              _snack('RUM session stopped');
            },
          ),
        ],
      ),
    );
  }
}
