import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todoapp/features/auth/data/datasources/todo_firestore_datasource.dart';
import 'package:todoapp/features/auth/data/repositories/todo_repository_impl.dart';
import 'package:todoapp/features/auth/domain/entities/todo_entity.dart';
import 'package:todoapp/features/auth/domain/usecases/add_todos_usecase.dart';
import 'package:todoapp/features/auth/domain/usecases/delete_todos_usecase.dart';
import 'package:todoapp/features/auth/domain/usecases/get_todos_usecase.dart';
import 'package:todoapp/features/auth/domain/usecases/update_todos_usecase.dart';
import 'package:uuid/uuid.dart';

// Провайдер репозитория и UseCases
final todoDatasourceProvider = Provider(
  (ref) => TodoFirestoreDatasource(FirebaseFirestore.instance),
);
final todoRepositoryProvider = Provider(
  (ref) => TodoRepositoryImpl(ref.watch(todoDatasourceProvider)),
);
final getTodosUseCaseProvider = Provider(
  (ref) => GetTodosUsecase(ref.watch(todoRepositoryProvider)),
);
final addTodoUseCaseProvider = Provider(
  (ref) => AddTodosUsecase(ref.watch(todoRepositoryProvider)),
);
final updateTodoUseCaseProvider = Provider(
  (ref) => UpdateTodosUsecase(ref.watch(todoRepositoryProvider)),
);
final deleteTodoUseCaseProvider = Provider(
  (ref) => DeleteTodosUsecase(ref.watch(todoRepositoryProvider)),
);
final uuidProvider = Provider((ref) => const Uuid());

final todoListNotifierProvider = StreamProvider.autoDispose<List<TodoEntity>>((
  ref,
) {
  final datasource = ref.watch(todoDatasourceProvider);
  return datasource.getTodoStream();
});

class TodoActionsNotifier extends AsyncNotifier<void> {
  late final AddTodosUsecase addUseCase;
  late final UpdateTodosUsecase updateUseCase;
  late final DeleteTodosUsecase deleteUseCase;
  late final Uuid uuid;

  @override
  Future<void> build() async {
    final ref = this.ref;
    addUseCase = ref.read(addTodoUseCaseProvider);
    updateUseCase = ref.read(updateTodoUseCaseProvider);
    deleteUseCase = ref.read(deleteTodoUseCaseProvider);
    uuid = ref.read(uuidProvider);
  }

  Future<void> addTodo(String title, String description) async {
    state = const AsyncLoading();
    if (title.isEmpty) {
      state = AsyncError('Заполните title', StackTrace.current);
      return;
    }
    try {
      final id = uuid.v4();
      await addUseCase.call(
        TodoEntity(
          id: id,
          title: title,
          description: description,
          isDone: false,
        ),
      );
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }

  Future<void> updateTodo(TodoEntity todo) async {
    state = const AsyncLoading();
    try {
      await updateUseCase.call(todo);
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }

  Future<void> deleteTodo(String id) async {
    state = const AsyncLoading();
    try {
      await deleteUseCase.call(id);
      state = const AsyncData(null);
    } catch (e) {
      state = AsyncError(e, StackTrace.current);
    }
  }
}

// Провайдер для Notifier
final todoActionsProvider = AsyncNotifierProvider<TodoActionsNotifier, void>(
  () => TodoActionsNotifier(),
);
