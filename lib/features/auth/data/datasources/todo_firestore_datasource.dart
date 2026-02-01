import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:todoapp/features/auth/data/models/todo_model.dart';

class TodoFirestoreDatasource {
  final FirebaseFirestore firestore;

  TodoFirestoreDatasource(this.firestore);

  final String collection = 'todos';

  Stream<List<TodoModel>> getTodoStream() {
    return firestore
        .collection(collection)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((doc) => TodoModel.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  Future<void> addTodo(TodoModel todo) async {
    await firestore.collection(collection).doc(todo.id).set(todo.toMap());
  }

  Future<void> updateTodo(TodoModel todo) async {
    await firestore.collection(collection).doc(todo.id).update(todo.toMap());
  }

  Future<void> deleteTodo(String id) async {
    await firestore.collection(collection).doc(id).delete();
  }
}
