import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Quizmain/Data/Controller/quiz_controller.dart';


class QuizTimerWidget extends StatelessWidget {
  final QuizController controller;

  const QuizTimerWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          height: 50,
          width: 50,
          child: CircularProgressIndicator(
            value:
                (controller.remainingMinutes * 60 +
                    controller.remainingSeconds) /
                (controller.totalMinutes * 60),
            strokeWidth: 5,
            backgroundColor: Colors.grey,
            valueColor: AlwaysStoppedAnimation<Color>(
              controller.getTimerColor(),
            ),
          ),
        ),
        CustomText(
          title:
              '${controller.remainingMinutes.toString().padLeft(2, '0')}:${controller.remainingSeconds.toString().padLeft(2, '0')}',
          style: Styles.textStyle7,
        ),
      ],
    );
  }
}
