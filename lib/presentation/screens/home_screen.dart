import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_events.dart';
import 'package:optx_datadog_demo/presentation/routes.dart';
import 'package:optx_datadog_demo/presentation/widgets/demo_scaffold.dart';
import 'package:optx_datadog_demo/presentation/widgets/tracked_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _MenuItem {
  const _MenuItem(this.title, this.subtitle, this.icon, this.route);

  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
}

class _HomeScreenState extends State<HomeScreen> with TrackedScreenMixin {
  static const List<_MenuItem> _items = <_MenuItem>[
    _MenuItem('Posts', 'GET /posts', Icons.article, AppRoutes.POSTS),
    _MenuItem('Users', 'GET /users', Icons.people, AppRoutes.USERS),
    _MenuItem(
      'Todos',
      'GET /todos + toggle events',
      Icons.checklist,
      AppRoutes.TODOS,
    ),
    _MenuItem('Create Post', 'POST /posts', Icons.edit, AppRoutes.CREATE_POST),
    _MenuItem('Albums', 'GET /albums', Icons.photo_album, AppRoutes.ALBUMS),
    _MenuItem(
      'Settings',
      'User info, attributes, session',
      Icons.settings,
      AppRoutes.SETTINGS,
    ),
    _MenuItem(
      'Error Lab',
      'Crashes, errors, 404s',
      Icons.bug_report,
      AppRoutes.ERROR_LAB,
    ),
  ];

  @override
  String get screenName => AnalyticsEvents.HOME_SCREEN;

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'OPTX Datadog Demo',
      screenName: screenName,
      body: ListView.separated(
        itemCount: _items.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (BuildContext context, int index) {
          final _MenuItem item = _items[index];
          return ListTile(
            leading: Icon(item.icon),
            title: Text(item.title),
            subtitle: Text(item.subtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              track(AnalyticsEvents.HOME_MENU_TAP, <String, Object>{
                'target': item.route,
              });
              Navigator.pushNamed(context, item.route);
            },
          );
        },
      ),
    );
  }
}
