import 'package:todoapp/features/auth/domain/entities/todo_entity.dart';
import 'package:todoapp/features/auth/domain/repositories/todo_repository.dart';

class UpdateTodosUsecase {
  final TodoRepository repository;

  UpdateTodosUsecase(this.repository);

  Future<void> call(TodoEntity todo) async {
    await repository.updateTodo(todo);
  }
}
