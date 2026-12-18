import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/todo.dart';

class TodosNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() => const [];

  void add(String title, {String? note, DateTime? dueDate}) {
    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      note: note,
      dueDate: dueDate,
    );
    state = [todo, ...state];
  }

  void toggle(String id) => state = [
        for (final t in state)
          if (t.id == id) t.copyWith(done: !t.done) else t,
      ];

  void update(Todo updated) => state = [
        for (final t in state)
          if (t.id == updated.id) updated else t,
      ];

  int remove(String id) {
    final i = state.indexWhere((t) => t.id == id);
    if (i == -1) return -1;
    state = [...state]..removeAt(i);
    return i;
  }

  void restore(Todo todo, int index) {
    final i = index > state.length ? state.length : index;
    state = [...state]..insert(i, todo);
  }
}

final todosProvider =
    NotifierProvider<TodosNotifier, List<Todo>>(TodosNotifier.new);
