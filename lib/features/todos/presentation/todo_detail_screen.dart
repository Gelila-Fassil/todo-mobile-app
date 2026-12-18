import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/spacing.dart';
import '../domain/todo.dart';
import 'todo_tile.dart';
import 'todos_notifier.dart';

class TodoDetailScreen extends ConsumerStatefulWidget {
  const TodoDetailScreen({super.key, this.todoId});

  final String? todoId;

  @override
  ConsumerState<TodoDetailScreen> createState() => _TodoDetailScreenState();
}

class _TodoDetailScreenState extends ConsumerState<TodoDetailScreen> {
  late final TextEditingController _title;
  late final TextEditingController _note;
  Todo? _existing;
  DateTime? _due;
  bool _notFound = false;

  @override
  void initState() {
    super.initState();
    if (widget.todoId != null) {
      _existing = ref
          .read(todosProvider)
          .where((t) => t.id == widget.todoId)
          .firstOrNull;
      _notFound = _existing == null;
    }
    _title = TextEditingController(text: _existing?.title ?? '');
    _note = TextEditingController(text: _existing?.note ?? '');
    _due = _existing?.dueDate;

    _title.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _title.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _due ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );
    if (!mounted) return;
    if (picked != null) setState(() => _due = picked);
  }

  void _save() {
    final title = _title.text.trim();
    if (title.isEmpty) return;
    final noteText = _note.text.trim();
    final note = noteText.isEmpty ? null : noteText;
    final notifier = ref.read(todosProvider.notifier);

    if (_existing != null) {
      notifier.update(
        Todo(
          id: _existing!.id,
          title: title,
          note: note,
          dueDate: _due,
          done: _existing!.done,
        ),
      );
    } else {
      notifier.add(title, note: note, dueDate: _due);
    }
    context.pop();
  }

  void _delete() {
    deleteWithUndo(context, ref, _existing!);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    if (_notFound) {
      return Scaffold(
        appBar: AppBar(title: const Text('Todo')),
        body: const Center(child: Text('Todo not found')),
      );
    }

    final isEditing = _existing != null;
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit todo' : 'New todo')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.m),
        children: [
          TextField(
            controller: _title,
            autofocus: !isEditing,
            decoration: const InputDecoration(
              labelText: 'Title (required)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          TextField(
            controller: _note,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Note (optional)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _pickDate,
                  icon: const Icon(Icons.calendar_today),
                  label: Text(
                    _due == null
                        ? 'Set due date'
                        : MaterialLocalizations.of(context)
                            .formatMediumDate(_due!),
                  ),
                ),
              ),
              if (_due != null)
                IconButton(
                  tooltip: 'Clear date',
                  onPressed: () => setState(() => _due = null),
                  icon: const Icon(Icons.close),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.l),
          FilledButton(
            onPressed: _title.text.trim().isEmpty ? null : _save,
            child: const Text('Save'),
          ),
          if (isEditing) ...[
            const SizedBox(height: AppSpacing.s),
            OutlinedButton(
              onPressed: _delete,
              style: OutlinedButton.styleFrom(foregroundColor: cs.error),
              child: const Text('Delete'),
            ),
          ],
        ],
      ),
    );
  }
}
