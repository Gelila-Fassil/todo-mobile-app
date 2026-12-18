import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/motion.dart';
import '../domain/todo.dart';
import 'todos_notifier.dart';

void deleteWithUndo(BuildContext context, WidgetRef ref, Todo todo) {
  final notifier = ref.read(todosProvider.notifier);
  final index = notifier.remove(todo.id);

  ScaffoldMessenger.of(context)
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        content: Text('Deleted "${todo.title}"'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () => notifier.restore(todo, index),
        ),
      ),
    );
}

class TodoTile extends ConsumerWidget {
  const TodoTile({super.key, required this.todo});

  final Todo todo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final due = todo.dueDate;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: motion(context, 400),
      builder: (context, v, child) => Opacity(
        opacity: v,
        child:
            Transform.translate(offset: Offset(0, 20 * (1 - v)), child: child),
      ),
      child: Dismissible(
        key: ValueKey('dismiss_${todo.id}'),
        direction: DismissDirection.endToStart,
        background: Container(
          color: cs.errorContainer,
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 24),
          child: Icon(Icons.delete, color: cs.onErrorContainer),
        ),
        onDismissed: (_) => deleteWithUndo(context, ref, todo),
        child: ListTile(
          leading: Checkbox(
            value: todo.done,
            onChanged: (_) => ref.read(todosProvider.notifier).toggle(todo.id),
          ),
          title: AnimatedDefaultTextStyle(
            duration: motion(context, 250),
            style: tt.bodyLarge!.copyWith(
              decoration: todo.done ? TextDecoration.lineThrough : null,
              color: todo.done ? cs.outline : cs.onSurface,
            ),
            child: Text(todo.title),
          ),
          subtitle: due == null
              ? null
              : Text(
                  'Due ${MaterialLocalizations.of(context).formatMediumDate(due)}',
                ),
          onTap: () => context.push('/todo/${todo.id}'),
          trailing: IconButton(
            tooltip: 'Delete',
            icon: const Icon(Icons.delete_outline),
            onPressed: () => deleteWithUndo(context, ref, todo),
          ),
        ),
      ),
    );
  }
}
