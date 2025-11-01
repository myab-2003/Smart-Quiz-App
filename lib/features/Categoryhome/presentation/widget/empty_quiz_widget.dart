import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/Custom_button.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';

class EmptyQuizWidget extends StatelessWidget {
  const EmptyQuizWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.quiz_outlined,
            size: 60,
            color: Theme.of(context).primaryColor,
          ),
          SizedBox(height: SizeConfig.defaultSize! * 1),
          CustomText(
            title: 'No Quizzes available \n in this category !!',
            style: Styles.textStyle8,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: SizeConfig.defaultSize! * 3),
          SizedBox(
            height: SizeConfig.defaultSize! * 6,
            child: MainCustombuttons(
              buttonname: ' Go Back',
              OnTap: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
