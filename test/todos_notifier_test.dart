import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/todos/presentation/todos_notifier.dart';

void main() {
  test('add, toggle, delete and undo', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    final n = c.read(todosProvider.notifier);

    n.add('Buy milk');
    final todo = c.read(todosProvider).first;

    n.toggle(todo.id);
    expect(c.read(todosProvider).first.done, true);

    final done = c.read(todosProvider).first;
    final i = n.remove(done.id);
    expect(c.read(todosProvider), isEmpty);

    n.restore(done, i);
    expect(c.read(todosProvider), [done]);
  });
}
