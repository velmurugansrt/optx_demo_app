import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_events.dart';
import 'package:optx_datadog_demo/data/models/models.dart';
import 'package:optx_datadog_demo/data/repositories/demo_repository.dart';
import 'package:optx_datadog_demo/presentation/widgets/async_content.dart';
import 'package:optx_datadog_demo/presentation/widgets/demo_scaffold.dart';
import 'package:optx_datadog_demo/presentation/widgets/tracked_screen.dart';

class UserDetailScreen extends StatefulWidget {
  const UserDetailScreen({super.key, required this.userId});

  final int userId;

  @override
  State<UserDetailScreen> createState() => _UserDetailScreenState();
}

class _UserDetailScreenState extends State<UserDetailScreen>
    with TrackedScreenMixin {
  late Future<UserModel> _future = DemoRepository.instance.getUser(
    widget.userId,
  );

  @override
  String get screenName => AnalyticsEvents.USER_DETAIL_SCREEN;

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'User #${widget.userId}',
      screenName: screenName,
      body: AsyncContent<UserModel>(
        future: _future,
        onRetry: () => setState(
          () => _future = DemoRepository.instance.getUser(widget.userId),
        ),
        builder: (BuildContext context, UserModel user) => ListView(
          children: <Widget>[
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(user.name),
              subtitle: Text('@${user.username}'),
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: Text(user.email),
              onTap: () => track(
                AnalyticsEvents.USER_DETAIL_EMAIL_TAP,
                <String, Object>{'user_id': user.id},
              ),
            ),
            ListTile(leading: const Icon(Icons.phone), title: Text(user.phone)),
            ListTile(
              leading: const Icon(Icons.language),
              title: Text(user.website),
            ),
            ListTile(
              leading: const Icon(Icons.location_city),
              title: Text(user.city),
            ),
            ListTile(
              leading: const Icon(Icons.business),
              title: Text(user.company),
            ),
          ],
        ),
      ),
    );
  }
}
