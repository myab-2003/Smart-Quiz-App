import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/core/Utils/widgets/Custom_button.dart';

class HeaderAddQuestionRow extends StatelessWidget {
  final VoidCallback onAddQuestion;
  const HeaderAddQuestionRow({super.key, required this.onAddQuestion});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(title: 'Questions', style: Styles.textStyle6),
        
          Expanded(
            child: MainCustombuttons(
              buttonname: 'Add Question',
              textstyle: Styles.textStyle3,
              OnTap: onAddQuestion,
            ),
          ),
       
      ],
    );
  }
}
