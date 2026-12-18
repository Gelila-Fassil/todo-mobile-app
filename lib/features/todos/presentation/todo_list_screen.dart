import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/motion.dart';
import '../../../app/spacing.dart';
import '../../../app/theme_mode_provider.dart';
import 'todo_tile.dart';
import 'todos_notifier.dart';

class TodoListScreen extends ConsumerWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todosProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Todos'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: () => ref
                .read(themeModeProvider.notifier)
                .set(isDark ? ThemeMode.light : ThemeMode.dark),
            icon: AnimatedSwitcher(
              duration: motion(context, 300),
              transitionBuilder: (child, anim) =>
                  RotationTransition(turns: anim, child: child),
              child: Icon(
                isDark ? Icons.light_mode : Icons.dark_mode,
                key: ValueKey(isDark),
              ),
            ),
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: motion(context, 250),
        child: todos.isEmpty
            ? const _EmptyState(key: ValueKey('empty'))
            : ListView.builder(
                key: const ValueKey('list'),
                padding: const EdgeInsets.only(bottom: 88),
                itemCount: todos.length,
                itemBuilder: (context, i) =>
                    TodoTile(key: ValueKey(todos[i].id), todo: todos[i]),
              ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add todo',
        onPressed: () => context.push('/todo/new'),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'No todos yet.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSpacing.m),
          FilledButton(
            onPressed: () => context.push('/todo/new'),
            child: const Text('Add your first todo'),
          ),
        ],
      ),
    );
  }
}
