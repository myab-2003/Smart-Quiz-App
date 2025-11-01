import 'package:flutter/material.dart';
import 'package:quizapp/features/AddQuizzes/presentation/widget/quiz_details_section.dart';

class EditQuizDetailsSection extends StatelessWidget {
  const EditQuizDetailsSection({
    super.key,
    required this.titleController,
    required this.timeLimitController,
    required this.selectedCategoryId,
    required this.onCategoryChanged,
  });

  final TextEditingController titleController;
  final TextEditingController timeLimitController;
  final String? selectedCategoryId;
  final Function(String?) onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    return QuizDetailsSection(
      titleController: titleController,
      timeLimitController: timeLimitController,
      selectedCategoryId: selectedCategoryId,
      onCategoryChanged: onCategoryChanged,
    );
  }
}
