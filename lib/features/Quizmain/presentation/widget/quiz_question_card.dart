import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/Custom_button.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Home/Data/Model/question.dart';
import 'package:quizapp/features/Quizmain/Data/Controller/quiz_controller.dart';

class QuestionCards extends StatelessWidget {
  const QuestionCards({
    super.key,
    required this.question,
    required this.index,
    required this.controller,
    required this.pageController,
  });

  final Question question;
  final int index;
  final QuizController controller;
  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return Container(
          margin: EdgeInsets.all(SizeConfig.defaultSize! * 2),
          padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.75),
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
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              CustomText(
                title: 'Question ${index + 1}',
                style: Styles.textStyle8.copyWith(color: Kwhitecolor),
              ),
              SizedBox(height: SizeConfig.defaultSize! * 1),
              CustomText(
                title: question.text,
                style: Styles.textStyle1.copyWith(color: Kblackcolor),
              ),
              SizedBox(height: SizeConfig.defaultSize! * 1.5),
              ...question.options.asMap().entries.map((entry) {
                final optionIndex = entry.key;
                final option = entry.value;
                final isSelected =
                    controller.selectedAnswers[index] == optionIndex;
                final isCorrect =
                    controller.selectedAnswers[index] ==
                    question.correctoptiopn;

                return Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: SizeConfig.defaultSize! * 1,
                  ),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    decoration: BoxDecoration(
                      color: Kgreycolor.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        width: 2,
                        color: isSelected
                            ? (isCorrect ? Colors.green : Colors.redAccent)
                            : Kwhitecolor,
                      ),
                    ),
                    child: ListTile(
                      onTap: controller.selectedAnswers[index] == null
                          ? () => controller.selectAnswer(optionIndex)
                          : null,
                      title: CustomText(
                        title: option,
                        style: Styles.textStyle3.copyWith(
                          color: isSelected
                              ? (isCorrect ? Colors.green : Colors.redAccent)
                              : Kblackcolor,
                        ),
                      ),
                      trailing: isSelected
                          ? (isCorrect
                                ? const Icon(
                                    Icons.check_circle_outline_rounded,
                                    color: Colors.green,
                                  )
                                : const Icon(Icons.close, color: Colors.red))
                          : null,
                    ),
                  ),
                );
              }),
              SizedBox(height: SizeConfig.defaultSize! * 3),
              MainCustombuttons(
                buttonname: index == controller.quiz.questions.length - 1
                    ? 'Submit'
                    : 'Next Question',
                OnTap: () {
                  if (controller.selectedAnswers[index] != null) {
                    controller.nextQuestion(pageController);
                  }
                },
                color: Kpurplecolor,
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: const Duration(milliseconds: 500))
        .slideY(begin: 0.1, end: 0);
  }
}
