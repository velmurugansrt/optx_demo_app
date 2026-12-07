import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_events.dart';
import 'package:optx_datadog_demo/data/models/models.dart';
import 'package:optx_datadog_demo/data/repositories/demo_repository.dart';
import 'package:optx_datadog_demo/presentation/routes.dart';
import 'package:optx_datadog_demo/presentation/widgets/async_content.dart';
import 'package:optx_datadog_demo/presentation/widgets/demo_scaffold.dart';
import 'package:optx_datadog_demo/presentation/widgets/tracked_screen.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> with TrackedScreenMixin {
  late Future<List<PostModel>> _future = DemoRepository.instance.getPosts();

  @override
  String get screenName => AnalyticsEvents.POSTS_SCREEN;

  void _reload() {
    track(AnalyticsEvents.POSTS_REFRESH);
    setState(() => _future = DemoRepository.instance.getPosts());
  }

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Posts',
      screenName: screenName,
      actions: <Widget>[
        IconButton(icon: const Icon(Icons.refresh), onPressed: _reload),
      ],
      body: AsyncContent<List<PostModel>>(
        future: _future,
        onRetry: _reload,
        isEmpty: (List<PostModel> d) => d.isEmpty,
        builder: (BuildContext context, List<PostModel> posts) =>
            RefreshIndicator(
              onRefresh: () async {
                _reload();
                await _future;
              },
              child: ListView.separated(
                itemCount: posts.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (BuildContext context, int i) => ListTile(
                  leading: CircleAvatar(child: Text('${posts[i].id}')),
                  title: Text(
                    posts[i].title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    posts[i].body,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () {
                    track(AnalyticsEvents.POSTS_ITEM_TAP, <String, Object>{
                      'post_id': posts[i].id,
                    });
                    Navigator.pushNamed(
                      context,
                      AppRoutes.POST_DETAIL,
                      arguments: posts[i].id,
                    );
                  },
                ),
              ),
            ),
      ),
    );
  }
}
