import 'package:todoapp/features/auth/domain/repositories/todo_repository.dart';

class DeleteTodosUsecase {
  final TodoRepository repository;

  DeleteTodosUsecase(this.repository);

  Future<void> call(String id) async {
    await repository.deleteTodo(id);
  }
}
