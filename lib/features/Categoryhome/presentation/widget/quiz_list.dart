import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';
import 'quiz_card.dart';

class QuizList extends StatelessWidget {
  final List<Quiz> quizzes;

  const QuizList({super.key, required this.quizzes});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.defaultSize! * 0.75),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: quizzes.length,
        itemBuilder: (context, index) {
          return QuizCard(quiz: quizzes[index], index: index);
        },
      ),
    );
  }
}
