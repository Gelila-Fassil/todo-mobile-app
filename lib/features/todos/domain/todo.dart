class Todo {
  const Todo({
    required this.id,
    required this.title,
    this.note,
    this.dueDate,
    this.done = false,
  });

  final String id;
  final String title;
  final String? note;
  final DateTime? dueDate;
  final bool done;

  Todo copyWith({String? title, bool? done}) => Todo(
        id: id,
        title: title ?? this.title,
        note: note,
        dueDate: dueDate,
        done: done ?? this.done,
      );

  @override
  bool operator ==(Object other) =>
      other is Todo &&
      other.id == id &&
      other.title == title &&
      other.note == note &&
      other.dueDate == dueDate &&
      other.done == done;

  @override
  int get hashCode => Object.hash(id, title, note, dueDate, done);
}
