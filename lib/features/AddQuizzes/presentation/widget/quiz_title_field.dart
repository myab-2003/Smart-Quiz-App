import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/widgets/custom_text_form_field.dart';

class QuizTitleField extends StatelessWidget {
  final TextEditingController controller;

  const QuizTitleField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      controller: controller,
      labelText: 'Quiz Title',
      hintText: 'Enter quiz title',
      prefixIcon: Icons.title,
      validator: (value) =>
          value == null || value.isEmpty ? 'Please enter quiz title' : null,
    );
  }
}
