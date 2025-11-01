import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/widgets/custom_text_form_field.dart';

class QuizTimeField extends StatelessWidget {
  final TextEditingController controller;

  const QuizTimeField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      controller: controller,
      labelText: 'Time Limit (minutes)',
      hintText: 'Enter time limit in minutes',
      prefixIcon: Icons.timer,
      keyboardType: TextInputType.number,
      validator: (value) {
        final n = int.tryParse(value ?? '');
        if (n == null || n <= 0) return 'Enter valid number';
        return null;
      },
    );
  }
}
