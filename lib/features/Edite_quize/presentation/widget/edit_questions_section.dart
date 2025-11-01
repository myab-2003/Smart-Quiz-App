import 'package:flutter/material.dart';
import 'package:quizapp/features/AddQuizzes/data/model/question_form_item.dart';
import 'package:quizapp/features/AddQuizzes/presentation/widget/questions_section.dart';

class EditQuestionsSection extends StatelessWidget {
  const EditQuestionsSection({
    super.key,
    required this.questionItems,
    required this.onAddQuestion,
    required this.onRemoveQuestion,
    required this.setStateCallback,
  });

  final List<QuestionFormItem> questionItems;
  final VoidCallback onAddQuestion;
  final void Function(int) onRemoveQuestion;
  final void Function(VoidCallback) setStateCallback;

  @override
  Widget build(BuildContext context) {
    return QuestionsSection(
      questionItems: questionItems,
      onAddQuestion: onAddQuestion,
      onRemoveQuestion: onRemoveQuestion,
      setStateCallback: setStateCallback,
    );
  }
}
