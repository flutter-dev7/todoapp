import 'package:flutter/material.dart';
import 'package:todoapp/features/auth/presentation/components/button/auth_button.dart';
import 'package:todoapp/features/auth/presentation/components/text_field/auth_text_field.dart';

class DialogBox extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final VoidCallback saveOnPressed;
  final VoidCallback canselOnPressed;
  const DialogBox({
    super.key,
    required this.titleController,
    required this.descriptionController,
    required this.saveOnPressed,
    required this.canselOnPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.green[400],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12),
      ),
      title: Text(
        'Создать задачу',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: Colors.white,
        ),
        textAlign: TextAlign.center,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AuthTextField(
            controller: titleController,
            labelText: 'Введите заголовок',
          ),
          SizedBox(height: 10),
          AuthTextField(
            controller: descriptionController,
            labelText: 'Введите описание',
          ),
        ],
      ),
      actions: [
        AuthButton(
          onPressed: canselOnPressed,
          text: 'Отмена',
          color: Colors.red,
        ),
        AuthButton(
          onPressed: saveOnPressed,
          text: 'Сохранить',
          color: Colors.green,
        ),
      ],
    );
  }
}
