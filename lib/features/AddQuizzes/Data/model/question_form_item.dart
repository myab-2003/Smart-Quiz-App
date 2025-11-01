import 'package:flutter/material.dart';

class QuestionFormItem {
  final TextEditingController questionController;
  final List<TextEditingController> optionControllers;
  int correctOptionIndex;

  QuestionFormItem({
    required this.questionController,
    required this.optionControllers,
    this.correctOptionIndex = -1,
  });

  void dispose() {
    questionController.dispose();
    for (var controller in optionControllers) {
      controller.dispose();
    }
  }
}
