import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoapp/features/auth/presentation/components/dialog/dialog_box.dart';
import 'package:todoapp/features/auth/presentation/providers/todo_list_notifier.dart.dart';

class TodoPage extends ConsumerStatefulWidget {
  const TodoPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TodoPageState();
}

class _TodoPageState extends ConsumerState<TodoPage> {
  @override
  Widget build(BuildContext context) {
    final todoList = ref.watch(todoListNotifierProvider);
    return Scaffold(
      backgroundColor: Colors.green.shade200,
      appBar: AppBar(
        backgroundColor: Colors.green,
        centerTitle: true,
        title: Text(
          'TO DO',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: todoList.when(
        data: (todos) {
          if (todos.isEmpty) {
            return const Center(
              child: Text(
                'Нет задач',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            child: ListView.separated(
              itemBuilder: (context, index) {
                final todo = todos[index];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: ListTile(
                    leading: Checkbox(
                      activeColor: Colors.blue,
                      checkColor: Colors.white,
                      value: todo.isDone,
                      onChanged: (value) {
                        final updated = todo.copyWith(isDone: value);
                        ref
                            .read(todoActionsProvider.notifier)
                            .updateTodo(updated);
                      },
                    ),
                    title: Text(
                      todo.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        decoration: todo.isDone
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        decorationThickness: 2,
                      ),
                    ),
                    subtitle: Text(
                      todo.description,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        decoration: todo.isDone
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        decorationThickness: 2,
                      ),
                    ),
                    trailing: IconButton(
                      onPressed: () {
                        ref
                            .read(todoActionsProvider.notifier)
                            .deleteTodo(todo.id);
                      },
                      icon: Icon(Icons.delete, color: Colors.red),
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) => SizedBox(height: 10),
              itemCount: todos.length,
            ),
          );
        },
        error: (error, stackTrace) => Text(error.toString()),
        loading: () => CupertinoActivityIndicator(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          createTodo();
        },
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(100),
        ),
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void createTodo() {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          titleController: titleController,
          descriptionController: descriptionController,
          saveOnPressed: () async {
            await ref
                .read(todoActionsProvider.notifier)
                .addTodo(
                  titleController.text.trim(),
                  descriptionController.text.trim(),
                );
            final state = ref.watch(todoActionsProvider);
            state.when(
              data: (data) {
                titleController.clear();
                descriptionController.clear();
                Navigator.pop(context);
              },
              error: (error, stackTrace) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      error.toString(),
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    backgroundColor: Colors.red,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              loading: () {},
            );
          },
          canselOnPressed: () {
            Navigator.pop(context);
          },
        );
      },
    );
  }
}
