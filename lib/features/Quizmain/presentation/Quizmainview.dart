import 'package:flutter/material.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';
import 'package:quizapp/features/Quizmain/presentation/view/Quizmainbody.dart';

class Quizmainview extends StatelessWidget {
  const Quizmainview({super.key , this.quiz});
  final Quiz ?quiz;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        body: QuizMainBody(quiz: quiz,)
    );
  }
}