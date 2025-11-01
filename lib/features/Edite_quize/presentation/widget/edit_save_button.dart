import 'package:flutter/material.dart';
import 'package:quizapp/features/AddQuizzes/presentation/widget/save_quiz_button.dart';

class EditSaveButton extends StatelessWidget {
  const EditSaveButton({
    super.key,
    required this.isLoading,
    required this.onPressed,
  });

  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SaveQuizButton(isLoading: isLoading, onPressed: onPressed);
  }
}
