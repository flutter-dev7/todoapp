import 'package:todoapp/features/auth/domain/entities/todo_entity.dart';
import 'package:todoapp/features/auth/domain/repositories/todo_repository.dart';

class GetTodosUsecase {
  final TodoRepository repository;

  GetTodosUsecase(this.repository);

  Future<List<TodoEntity>> call() async {
    return await repository.getTodos();
  }
}
