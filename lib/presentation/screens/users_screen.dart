import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_events.dart';
import 'package:optx_datadog_demo/data/models/models.dart';
import 'package:optx_datadog_demo/data/repositories/demo_repository.dart';
import 'package:optx_datadog_demo/presentation/routes.dart';
import 'package:optx_datadog_demo/presentation/widgets/async_content.dart';
import 'package:optx_datadog_demo/presentation/widgets/demo_scaffold.dart';
import 'package:optx_datadog_demo/presentation/widgets/tracked_screen.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> with TrackedScreenMixin {
  late Future<List<UserModel>> _future = DemoRepository.instance.getUsers();

  @override
  String get screenName => AnalyticsEvents.USERS_SCREEN;

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Users',
      screenName: screenName,
      body: AsyncContent<List<UserModel>>(
        future: _future,
        onRetry: () =>
            setState(() => _future = DemoRepository.instance.getUsers()),
        isEmpty: (List<UserModel> d) => d.isEmpty,
        builder: (BuildContext context, List<UserModel> users) =>
            ListView.separated(
              itemCount: users.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (BuildContext context, int i) => ListTile(
                leading: CircleAvatar(child: Text(users[i].name[0])),
                title: Text(users[i].name),
                subtitle: Text('@${users[i].username} • ${users[i].company}'),
                onTap: () {
                  track(AnalyticsEvents.USERS_ITEM_TAP, <String, Object>{
                    'user_id': users[i].id,
                  });
                  Navigator.pushNamed(
                    context,
                    AppRoutes.USER_DETAIL,
                    arguments: users[i].id,
                  );
                },
              ),
            ),
      ),
    );
  }
}
