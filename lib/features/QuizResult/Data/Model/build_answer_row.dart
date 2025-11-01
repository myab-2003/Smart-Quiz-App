import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/core/Utils/styles.dart';

Widget buildAnswerRow(String label, String answer, Color answerColor) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      CustomText(title: label, style: Styles.textStyle8),
      SizedBox(height: SizeConfig.defaultSize! * 1),
      Container(
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.defaultSize! * 1.5,
          vertical: SizeConfig.defaultSize! * 0.5,
        ),
        child: CustomText(
          title: answer,
          style: Styles.textStyle4.copyWith(color: answerColor),
        ),
      ),
    ],
  );
}
