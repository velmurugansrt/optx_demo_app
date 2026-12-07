import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_events.dart';
import 'package:optx_datadog_demo/data/models/models.dart';
import 'package:optx_datadog_demo/data/repositories/demo_repository.dart';
import 'package:optx_datadog_demo/presentation/widgets/async_content.dart';
import 'package:optx_datadog_demo/presentation/widgets/demo_scaffold.dart';
import 'package:optx_datadog_demo/presentation/widgets/tracked_screen.dart';

class PostDetailScreen extends StatefulWidget {
  const PostDetailScreen({super.key, required this.postId});

  final int postId;

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen>
    with TrackedScreenMixin {
  late Future<(PostModel, List<CommentModel>)> _future = _load();
  bool _liked = false;

  @override
  String get screenName => AnalyticsEvents.POST_DETAIL_SCREEN;

  Future<(PostModel, List<CommentModel>)> _load() async {
    final (PostModel, List<CommentModel>) result = await (
      DemoRepository.instance.getPost(widget.postId),
      DemoRepository.instance.getComments(widget.postId),
    ).wait;
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return DemoScaffold(
      title: 'Post #${widget.postId}',
      screenName: screenName,
      actions: <Widget>[
        IconButton(
          icon: Icon(_liked ? Icons.favorite : Icons.favorite_border),
          onPressed: () {
            setState(() => _liked = !_liked);
            track(AnalyticsEvents.POST_DETAIL_LIKE_TAP, <String, Object>{
              'post_id': widget.postId,
              'liked': _liked,
            });
          },
        ),
      ],
      body: AsyncContent<(PostModel, List<CommentModel>)>(
        future: _future,
        onRetry: () => setState(() => _future = _load()),
        builder: (BuildContext context, (PostModel, List<CommentModel>) data) {
          final (PostModel post, List<CommentModel> comments) = data;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              Text(post.title, style: text.titleLarge),
              const SizedBox(height: 8),
              Text(post.body, style: text.bodyLarge),
              const SizedBox(height: 24),
              Text('Comments (${comments.length})', style: text.titleMedium),
              for (final CommentModel c in comments)
                Card(
                  child: ListTile(
                    title: Text(c.name),
                    subtitle: Text('${c.email}\n${c.body}'),
                    isThreeLine: true,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
