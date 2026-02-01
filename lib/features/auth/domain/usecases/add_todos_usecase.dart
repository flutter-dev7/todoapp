import 'package:todoapp/features/auth/domain/entities/todo_entity.dart';
import 'package:todoapp/features/auth/domain/repositories/todo_repository.dart';

class AddTodosUsecase {
  final TodoRepository repository;

  AddTodosUsecase(this.repository);

  Future<void> call(TodoEntity todo) async {
    await repository.addTodo(todo);
  }
}
