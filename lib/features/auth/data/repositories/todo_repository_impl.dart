import 'package:todoapp/features/auth/data/datasources/todo_firestore_datasource.dart';
import 'package:todoapp/features/auth/data/models/todo_model.dart';
import 'package:todoapp/features/auth/domain/entities/todo_entity.dart';
import 'package:todoapp/features/auth/domain/repositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoFirestoreDatasource datasource;

  TodoRepositoryImpl(this.datasource);

  @override
  Future<void> addTodo(TodoEntity todo) async {
    final model = TodoModel(
      id: todo.id,
      title: todo.title,
      description: todo.description,
      isDone: todo.isDone,
    );
    await datasource.addTodo(model);
  }

  @override
  Future<void> deleteTodo(String id) async {
    await datasource.deleteTodo(id);
  }

  @override
  Future<List<TodoEntity>> getTodos() async {
    final snapshot = await datasource.firestore.collection('todos').get();
    return snapshot.docs
        .map((doc) => TodoModel.fromMap(doc.data(), doc.id))
        .toList();
  }

  @override
  Future<void> updateTodo(TodoEntity todo) async {
    final model = TodoModel(
      id: todo.id,
      title: todo.title,
      description: todo.description,
      isDone: todo.isDone,
    );
    await datasource.updateTodo(model);
  }
}
