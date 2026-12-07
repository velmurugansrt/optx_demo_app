import 'package:flutter/material.dart';
import 'package:optx_datadog_demo/core/services/analytics/analytics_events.dart';
import 'package:optx_datadog_demo/data/models/models.dart';
import 'package:optx_datadog_demo/data/repositories/demo_repository.dart';
import 'package:optx_datadog_demo/presentation/widgets/async_content.dart';
import 'package:optx_datadog_demo/presentation/widgets/demo_scaffold.dart';
import 'package:optx_datadog_demo/presentation/widgets/tracked_screen.dart';

enum TodoFilter { all, open, done }

class TodosScreen extends StatefulWidget {
  const TodosScreen({super.key});

  @override
  State<TodosScreen> createState() => _TodosScreenState();
}

class _TodosScreenState extends State<TodosScreen> with TrackedScreenMixin {
  late Future<List<TodoModel>> _future = DemoRepository.instance.getTodos();
  TodoFilter _filter = TodoFilter.all;

  @override
  String get screenName => AnalyticsEvents.TODOS_SCREEN;

  @override
  Widget build(BuildContext context) {
    return DemoScaffold(
      title: 'Todos',
      screenName: screenName,
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8),
            child: SegmentedButton<TodoFilter>(
              segments: const <ButtonSegment<TodoFilter>>[
                ButtonSegment<TodoFilter>(
                  value: TodoFilter.all,
                  label: Text('All'),
                ),
                ButtonSegment<TodoFilter>(
                  value: TodoFilter.open,
                  label: Text('Open'),
                ),
                ButtonSegment<TodoFilter>(
                  value: TodoFilter.done,
                  label: Text('Done'),
                ),
              ],
              selected: <TodoFilter>{_filter},
              onSelectionChanged: (Set<TodoFilter> s) {
                setState(() => _filter = s.first);
                track(AnalyticsEvents.TODOS_FILTER_CHANGE, <String, Object>{
                  'filter': _filter.name,
                });
              },
            ),
          ),
          Expanded(
            child: AsyncContent<List<TodoModel>>(
              future: _future,
              onRetry: () =>
                  setState(() => _future = DemoRepository.instance.getTodos()),
              builder: (BuildContext context, List<TodoModel> todos) {
                final List<TodoModel> visible = todos
                    .where(
                      (TodoModel t) => switch (_filter) {
                        TodoFilter.all => true,
                        TodoFilter.open => !t.completed,
                        TodoFilter.done => t.completed,
                      },
                    )
                    .toList();
                return ListView.builder(
                  itemCount: visible.length,
                  itemBuilder: (BuildContext context, int i) =>
                      CheckboxListTile(
                        value: visible[i].completed,
                        title: Text(visible[i].title),
                        onChanged: (bool? v) {
                          setState(() => visible[i].completed = v ?? false);
                          track(AnalyticsEvents.TODOS_TOGGLE, <String, Object>{
                            'todo_id': visible[i].id,
                            'completed': visible[i].completed,
                          });
                        },
                      ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
