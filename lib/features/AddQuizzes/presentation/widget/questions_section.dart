// features/AddQuizzes/presentation/widget/questions_section.dart
import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/features/AddQuizzes/data/model/question_form_item.dart';
import 'package:quizapp/features/AddQuizzes/presentation/widget/question_card.dart';
import 'package:quizapp/features/AddQuizzes/presentation/widget/header_add_question_row.dart';

class QuestionsSection extends StatelessWidget {
  final List<QuestionFormItem> questionItems;
  final VoidCallback onAddQuestion;
  final Function(int) onRemoveQuestion;
  final Function(void Function()) setStateCallback;

  const QuestionsSection({
    super.key,
    required this.questionItems,
    required this.onAddQuestion,
    required this.onRemoveQuestion,
    required this.setStateCallback,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HeaderAddQuestionRow(onAddQuestion: onAddQuestion),
        SizedBox(height: SizeConfig.defaultSize! * 1.5),
        ...questionItems.asMap().entries.map((entry) {
          final i = entry.key;
          return QuestionCard(
            index: i,
            question: entry.value,
            onRemove: questionItems.length > 1
                ? () => onRemoveQuestion(i)
                : null,
            setStateCallback: setStateCallback,
          );
        }).toList(),
      ],
    );
  }
}
