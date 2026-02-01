import 'package:todoapp/features/auth/domain/entities/todo_entity.dart';

class TodoModel extends TodoEntity {
  TodoModel({
    required String id,
    required String title,
    required String description,
    required bool isDone,
  }) : super(id: id, title: title, description: description, isDone: isDone);

  factory TodoModel.fromMap(Map<String, dynamic> map, String id) {
    return TodoModel(
      id: id,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      isDone: map['isDone'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'isDone': isDone
    };
  }
}
