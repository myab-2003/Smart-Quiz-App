import 'package:flutter/material.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';
import 'package:quizapp/features/QuizResult/presentation/view/QuizResulbody.dart';

class QuizResultView extends StatelessWidget {
  const QuizResultView({
    super.key,
    required this.quiz,
    required this.correctAnswer,
    required this.totalQuestions,
    required this.selectedAnswer,
  });
  final Quiz quiz;
  final int totalQuestions;
  final int correctAnswer;
  final Map<int, int?> selectedAnswer;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: QuizResultbody(
        quiz: quiz,
        correctAnswer: correctAnswer,
        totalQuestions: totalQuestions,
        selectedAnswer: selectedAnswer,
      ),
    );
  }
}
