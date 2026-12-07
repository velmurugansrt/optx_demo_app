import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_services.dart';

class DemoScaffold extends StatelessWidget {
  const DemoScaffold({
    super.key,
    required this.title,
    required this.screenName,
    required this.body,
    this.actions = const <Widget>[],
    this.floatingActionButton,
  });

  final String title;
  final String screenName;
  final Widget body;
  final List<Widget> actions;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: <Widget>[
          ...actions,
          IconButton(
            tooltip: 'Datadog event log',
            icon: const Icon(Icons.receipt_long),
            onPressed: () => showEventLog(context),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(20),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              'view: $screenName',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
        ),
      ),
      body: body,
      floatingActionButton: floatingActionButton,
    );
  }
}

/// Bottom sheet showing everything that was sent through [AnalyticsService].
void showEventLog(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (BuildContext context) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      builder: (BuildContext context, ScrollController controller) =>
          ValueListenableBuilder<List<String>>(
            valueListenable: AnalyticsService.history,
            builder: (BuildContext context, List<String> items, _) => Column(
              children: <Widget>[
                ListTile(
                  title: Text('Datadog events (${items.length})'),
                  trailing: TextButton(
                    onPressed: () =>
                        AnalyticsService.history.value = <String>[],
                    child: const Text('Clear'),
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: ListView.separated(
                    controller: controller,
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (BuildContext context, int i) => Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Text(
                        items[i],
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
    ),
  );
}
