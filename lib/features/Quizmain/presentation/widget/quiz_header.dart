import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Quizmain/Data/Controller/quiz_controller.dart';
class QuizHeader extends StatelessWidget {
  const QuizHeader({super.key, required this.controller});
  final QuizController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(SizeConfig.defaultSize! * 2),
      padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Kgreycolor.withOpacity(0.5),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.cancel, size: 30),
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: SizeConfig.defaultSize! * 6,
                    width: SizeConfig.defaultSize! * 6,
                    child: CircularProgressIndicator(
                      value:
                          (controller.remainingMinutes * 60 +
                              controller.remainingSeconds) /
                          (controller.totalMinutes * 60),
                      strokeWidth: 5,
                      backgroundColor: Kgreycolor,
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
              ),
            ],
          ),
          SizedBox(height: SizeConfig.defaultSize! * 3),
          LinearProgressIndicator(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            value:
                (controller.currentQuestionIndex + 1) /
                controller.quiz.questions.length,
            backgroundColor: Kgreycolor,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
            minHeight: SizeConfig.defaultSize! * 0.75,
          ),
        ],
      ),
    );
  }
}
