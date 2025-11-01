import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';
import 'package:quizapp/features/QuizResult/Data/Model/build_answer_row.dart';

class DetailedAnalysisSection extends StatelessWidget {
  const DetailedAnalysisSection({
    super.key,
    required this.quiz,
    required this.selectedAnswer,
  });
  final Quiz quiz;
  final Map<int, int?> selectedAnswer;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.defaultSize! * 1.5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.analytics,
                color: Theme.of(context).primaryColor,
                size: SizeConfig.defaultSize! * 3,
              ),
              SizedBox(width: SizeConfig.defaultSize! * 1),
              CustomText(title: 'Detailed Analysis', style: Styles.textStyle6),
            ],
          ),
          SizedBox(height: SizeConfig.defaultSize! * 1.5),
          ...quiz.questions.asMap().entries.map((entry) {
            final index = entry.key;
            final question = entry.value;
            final selected = selectedAnswer[index];
            final isCorrect =
                selected != null && selected == question.correctoptiopn;

            return Padding(
              padding: EdgeInsets.only(bottom: SizeConfig.defaultSize! * 1),
              child: Container(
                padding: EdgeInsets.all(SizeConfig.defaultSize! * 0.5),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Kgreycolor,
                      blurRadius: 5,
                      offset: const Offset(2, 0),
                    ),
                  ],
                ),
                child: Theme(
                  data: Theme.of(
                    context,
                  ).copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    leading: Icon(
                      isCorrect ? Icons.check_circle_outline : Icons.close,
                      color: isCorrect ? Colors.green : Colors.redAccent,
                      size: SizeConfig.defaultSize! * 3.5,
                    ),
                    title: CustomText(
                      title: 'Question ${index + 1}',
                      style: Styles.textStyle4,
                    ),
                    children: [
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.only(
                          top: SizeConfig.defaultSize! * 2,
                          bottom: SizeConfig.defaultSize! * 2,
                          right: SizeConfig.defaultSize! * 1,
                          left: SizeConfig.defaultSize! * 4,
                        ),
                        decoration: BoxDecoration(
                          color: Kgreycolor.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              title: question.text,
                              style: Styles.textStyle8,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: SizeConfig.defaultSize! * 2),
                            buildAnswerRow(
                              'Your Answer :',
                              selected != null
                                  ? question.options[selected]
                                  : 'Not Answered Yet!',
                              isCorrect ? Colors.green : Colors.redAccent,
                            ),
                            SizedBox(height: SizeConfig.defaultSize! * 1),
                            buildAnswerRow(
                              'Correct Answer :',
                              question.options[question.correctoptiopn],
                              Colors.green,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ).animate().slideX(
              begin: 0.3,
              duration: const Duration(milliseconds: 300),
              delay: Duration(milliseconds: 100 * index),
            );
          }),
        ],
      ),
    );
  }
}
