import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'quiz_title_field.dart';
import 'quiz_category_dropdown.dart';
import 'quiz_time_field.dart';

class QuizDetailsSection extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController timeLimitController;
  final String? selectedCategoryId;
  final Function(String?) onCategoryChanged;

  const QuizDetailsSection({
    super.key,
    required this.titleController,
    required this.timeLimitController,
    required this.selectedCategoryId,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(title: 'Quiz Details', style: Styles.textStyle6),
        SizedBox(height: SizeConfig.defaultSize! * 3),
        QuizTitleField(controller: titleController),
        SizedBox(height: SizeConfig.defaultSize! * 2),
        QuizCategoryDropdown(
          selectedCategoryId: selectedCategoryId,
          onCategoryChanged: onCategoryChanged,
        ),
        SizedBox(height: SizeConfig.defaultSize! * 2),
        QuizTimeField(controller: timeLimitController),
      ],
    );
  }
}
