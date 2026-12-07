import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_events.dart';
import 'package:optx_datadog_demo/data/models/models.dart';
import 'package:optx_datadog_demo/data/repositories/demo_repository.dart';
import 'package:optx_datadog_demo/presentation/widgets/async_content.dart';
import 'package:optx_datadog_demo/presentation/widgets/demo_scaffold.dart';
import 'package:optx_datadog_demo/presentation/widgets/tracked_screen.dart';

class AlbumsScreen extends StatefulWidget {
  const AlbumsScreen({super.key});

  @override
  State<AlbumsScreen> createState() => _AlbumsScreenState();
}

class _AlbumsScreenState extends State<AlbumsScreen> with TrackedScreenMixin {
  late Future<List<AlbumModel>> _future = DemoRepository.instance.getAlbums();

  @override
  String get screenName => AnalyticsEvents.ALBUMS_SCREEN;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return DemoScaffold(
      title: 'Albums',
      screenName: screenName,
      body: AsyncContent<List<AlbumModel>>(
        future: _future,
        onRetry: () =>
            setState(() => _future = DemoRepository.instance.getAlbums()),
        isEmpty: (List<AlbumModel> d) => d.isEmpty,
        builder: (BuildContext context, List<AlbumModel> albums) =>
            GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: albums.length,
              itemBuilder: (BuildContext context, int i) => InkWell(
                onTap: () => track(
                  AnalyticsEvents.ALBUMS_ITEM_TAP,
                  <String, Object>{'album_id': albums[i].id},
                ),
                child: Card(
                  color: colors.secondaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Icon(
                          Icons.photo_album,
                          color: colors.onSecondaryContainer,
                        ),
                        const Spacer(),
                        Text(
                          albums[i].title,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: colors.onSecondaryContainer),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
      ),
    );
  }
}
