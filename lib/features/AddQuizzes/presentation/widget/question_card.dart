import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/custom_text_form_field.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/AddQuizzes/data/model/question_form_item.dart';

import 'option_field.dart';

class QuestionCard extends StatelessWidget {
  final int index;
  final QuestionFormItem question;
  final VoidCallback? onRemove;
  final Function(void Function()) setStateCallback;
  const QuestionCard({
    super.key,
    required this.index,
    required this.question,
    this.onRemove,
    required this.setStateCallback,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: SizeConfig.defaultSize! * 1),
      child: Padding(
        padding: EdgeInsets.all(SizeConfig.defaultSize! * 1),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  title: 'Question ${index + 1}',
                  style: Styles.textStyle3,
                ),
                if (onRemove != null)
                  IconButton(
                    onPressed: onRemove,
                    icon: const Icon(Icons.delete, color: Colors.red),
                  ),
              ],
            ),
            SizedBox(height: SizeConfig.defaultSize!),
            CustomTextFormField(
              controller: question.questionController,
              labelText: 'Question Title',
              hintText: 'Enter question text',
              prefixIcon: Icons.question_answer,
              validator: (v) =>
                  v == null || v.isEmpty ? 'Enter question text' : null,
            ),
            SizedBox(height: SizeConfig.defaultSize! * 2),
            ...question.optionControllers.asMap().entries.map(
              (entry) => OptionField(
                index: entry.key,
                optionController: entry.value,
                groupValue: question.correctOptionIndex,
                onChanged: (val) {
                  setStateCallback(() {
                    question.correctOptionIndex = val!;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
