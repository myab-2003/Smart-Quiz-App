import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';
import 'package:quizapp/features/Quizmain/presentation/Quizmainview.dart';
class QuizCard extends StatelessWidget {
  final Quiz quiz;
  final int index;
  const QuizCard({super.key, required this.quiz, required this.index});
  @override
  Widget build(BuildContext context) {
    return Card(
          margin: EdgeInsets.only(bottom: SizeConfig.defaultSize! * 3),
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Quizmainview(quiz: quiz),
                ),
              );
            },
            child: Padding(
              padding: EdgeInsets.all(SizeConfig.defaultSize! * 1.5),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(SizeConfig.defaultSize! * 1),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.quiz_rounded,
                      color: Theme.of(context).primaryColor.withOpacity(0.6),
                      size: 30,
                    ),
                  ),
                  SizedBox(width: SizeConfig.defaultSize! * 1),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(title: quiz.title, style: Styles.textStyle8),
                        SizedBox(height: SizeConfig.defaultSize! * 1),
                        Row(
                          children: [
                            Icon(
                              Icons.question_answer_outlined,
                              color: Theme.of(context).primaryColor,
                              size: 20,
                            ),
                            CustomText(
                              title: ' ${quiz.questions.length} Questions',
                              style: Styles.textStyle1,
                            ),
                            SizedBox(width: SizeConfig.defaultSize! * 2),
                            Icon(
                              Icons.timer_outlined,
                              color: Theme.of(context).primaryColor,
                              size: 20,
                            ),
                            CustomText(
                              title: ' ${quiz.timelimit} min',
                              style: Styles.textStyle1,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded, size: 20),
                ],
              ),
            ),
          ),
        )
        .animate(delay: Duration(milliseconds: 100 * index))
        .slideX(begin: 0.5, end: 0, duration: const Duration(milliseconds: 300))
        .fadeIn();
  }
}
