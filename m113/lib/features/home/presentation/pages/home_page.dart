import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/widgets/fullscreen_loader.dart';
import '../../../auth/presentation/state/auth_providers.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../state/task_list_providers.dart';
import '../state/task_list_state.dart';
import 'task_edit_page.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskState = ref.watch(taskListNotifierProvider);

    final isLoading = taskState.maybeWhen(
      loading: () => true,
      orElse: () => false,
    );

    final String? errorMessage = taskState.maybeWhen(
      error: (String message) => message,
      orElse: () => null,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
        actions: <Widget>[
          _OfflineIndicator(state: taskState),
          _StatisticsChip(state: taskState),
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () {
              ref.read(authNotifierProvider.notifier).logout();
            },
          ),
        ],
      ),
      body: FullscreenLoader(
        isLoading: isLoading,
        child: Column(
          children: <Widget>[
            _FilterBar(taskState: taskState),
            _SearchField(),
            if (errorMessage != null)
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  errorMessage,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
            Expanded(
              child: _TaskList(state: taskState),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final created = await Navigator.of(context).push<Task>(
            MaterialPageRoute<Task>(
              builder: (_) => const TaskEditPage(),
            ),
          );

          if (created != null) {
            ref.read(taskListNotifierProvider.notifier).loadTasks();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _OfflineIndicator extends StatelessWidget {
  const _OfflineIndicator({required this.state});

  final TaskListState state;

  @override
  Widget build(BuildContext context) {
    final bool isOffline = state.maybeWhen(
      loaded: (
        _,
        __,
        ___,
        ____,
        _____,
        bool isOffline,
      ) =>
          isOffline,
      orElse: () => false,
    );

    if (!isOffline) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: <Widget>[
          Icon(
            Icons.cloud_off,
            color: Theme.of(context).colorScheme.error,
            size: 18,
          ),
          const SizedBox(width: 4),
          Text(
            'Offline',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
          ),
        ],
      ),
    );
  }
}

class _StatisticsChip extends StatelessWidget {
  const _StatisticsChip({required this.state});

  final TaskListState state;

  @override
  Widget build(BuildContext context) {
    final (int completed, int active) = state.maybeWhen(
      loaded: (
        _,
        __,
        ___,
        int completed,
        int active,
        _____,
      ) =>
          (completed, active),
      orElse: () => (0, 0),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: InputChip(
        label: Text('Done: $completed | Active: $active'),
      ),
    );
  }
}

class _FilterBar extends ConsumerWidget {
  const _FilterBar({required this.taskState});

  final TaskListState taskState;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TaskFilter currentFilter = taskState.maybeWhen(
      loaded: (
        _,
        TaskFilter filter,
        __,
        ___,
        ____,
        _____,
      ) =>
          filter,
      orElse: () => TaskFilter.all,
    );

    void setFilter(TaskFilter filter) {
      ref.read(taskListNotifierProvider.notifier).updateFilter(filter);
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: <Widget>[
          ChoiceChip(
            label: const Text('All'),
            selected: currentFilter == TaskFilter.all,
            onSelected: (_) => setFilter(TaskFilter.all),
          ),
          const SizedBox(width: 8),
          ChoiceChip(
            label: const Text('Active'),
            selected: currentFilter == TaskFilter.active,
            onSelected: (_) => setFilter(TaskFilter.active),
          ),
          const SizedBox(width: 8),
          ChoiceChip(
            label: const Text('Completed'),
            selected: currentFilter == TaskFilter.completed,
            onSelected: (_) => setFilter(TaskFilter.completed),
          ),
        ],
      ),
    );
  }
}

class _SearchField extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: TextField(
        decoration: const InputDecoration(
          hintText: 'Search tasks...',
          prefixIcon: Icon(Icons.search),
        ),
        onChanged:
            ref.read(taskListNotifierProvider.notifier).updateSearchTerm,
      ),
    );
  }
}

class _TaskList extends ConsumerWidget {
  const _TaskList({required this.state});

  final TaskListState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Task> tasks = state.maybeWhen(
      loaded: (
        List<Task> tasks,
        _,
        __,
        ___,
        ____,
        _____,
      ) =>
          tasks,
      orElse: () => <Task>[],
    );

    if (tasks.isEmpty) {
      return const Center(child: Text('No tasks yet'));
    }

    return RefreshIndicator(
      onRefresh: () =>
          ref.read(taskListNotifierProvider.notifier).refresh(),
      child: ListView.separated(
        padding: const EdgeInsets.only(bottom: 80),
        itemCount: tasks.length,
        separatorBuilder: (_, __) => const Divider(height: 0),
        itemBuilder: (BuildContext context, int index) {
          final task = tasks[index];
          return ListTile(
            leading: Checkbox(
              value: task.completed,
              onChanged: (_) => ref
                  .read(taskListNotifierProvider.notifier)
                  .toggleTaskCompletion(task),
            ),
            title: Text(
              task.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text('User ID: ${task.userId}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () => ref
                  .read(taskListNotifierProvider.notifier)
                  .deleteTask(task.id),
            ),
            onTap: () async {
              final updated = await Navigator.of(context).push<Task>(
                MaterialPageRoute<Task>(
                  builder: (_) => TaskEditPage(task: task),
                ),
              );

              if (updated != null) {
                ref.read(taskListNotifierProvider.notifier).loadTasks();
              }
            },
          );
        },
      ),
    );
  }
}

