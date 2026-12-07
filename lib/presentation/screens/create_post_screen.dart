import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_events.dart';
import 'package:optx_datadog_demo/data/models/models.dart';
import 'package:optx_datadog_demo/data/repositories/demo_repository.dart';
import 'package:optx_datadog_demo/presentation/widgets/demo_scaffold.dart';
import 'package:optx_datadog_demo/presentation/widgets/tracked_screen.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen>
    with TrackedScreenMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _title = TextEditingController();
  final TextEditingController _body = TextEditingController();
  bool _submitting = false;
  PostModel? _created;

  @override
  String get screenName => AnalyticsEvents.CREATE_POST_SCREEN;

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    track(AnalyticsEvents.CREATE_POST_SUBMIT);
    setState(() => _submitting = true);
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    try {
      final PostModel post = await DemoRepository.instance.createPost(
        title: _title.text.trim(),
        body: _body.text.trim(),
      );
      track(AnalyticsEvents.CREATE_POST_SUCCESS, <String, Object>{
        'post_id': post.id,
      });
      setState(() => _created = post);
      messenger.showSnackBar(
        SnackBar(content: Text('Created post #${post.id}')),
      );
    } catch (e) {
      track(AnalyticsEvents.CREATE_POST_FAILURE, <String, Object>{
        'error': e.toString(),
      });
      messenger.showSnackBar(SnackBar(content: Text('Failed: $e')));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Create Post',
      screenName: screenName,
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: <Widget>[
            TextFormField(
              controller: _title,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
              validator: (String? v) =>
                  (v ?? '').trim().isEmpty ? 'Title is required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _body,
              minLines: 4,
              maxLines: 8,
              decoration: const InputDecoration(
                labelText: 'Body',
                border: OutlineInputBorder(),
              ),
              validator: (String? v) =>
                  (v ?? '').trim().isEmpty ? 'Body is required' : null,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _submitting ? null : _submit,
              icon: _submitting
                  ? const SizedBox.square(
                      dimension: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.send),
              label: const Text('Submit (POST /posts)'),
            ),
            if (_created != null) ...<Widget>[
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  title: Text('Response: id ${_created!.id}'),
                  subtitle: Text(_created!.toJson().toString()),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
