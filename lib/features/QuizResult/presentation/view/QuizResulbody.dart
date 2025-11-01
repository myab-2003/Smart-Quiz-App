import 'package:flutter/material.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';
import 'package:quizapp/features/QuizResult/Data/Logic/QuizResult_logic.dart';
import 'package:quizapp/features/QuizResult/presentation/widget/detailed_analysis_section.dart';
import 'package:quizapp/features/QuizResult/presentation/widget/result_header_section.dart';
import 'package:quizapp/features/QuizResult/presentation/widget/retry_button_section.dart';
import 'package:quizapp/features/QuizResult/presentation/widget/stats_section.dart';

class QuizResultbody extends StatefulWidget {
  const QuizResultbody({
    super.key,
    required this.quiz,
    required this.totalQuestions,
    required this.correctAnswer,
    required this.selectedAnswer,
  });

  final Quiz quiz;
  final int totalQuestions;
  final int correctAnswer;
  final Map<int, int?> selectedAnswer;

  @override
  State<QuizResultbody> createState() => _QuizResultbodyState();
}

class _QuizResultbodyState extends State<QuizResultbody> {
  late final QuizResultLogic logic;

  @override
  void initState() {
    super.initState();
    logic = QuizResultLogic(widget.totalQuestions, widget.correctAnswer);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ResultHeaderSection(
            logic: logic,
            quiz: widget.quiz,
            totalQuestions: widget.totalQuestions,
            correctAnswer: widget.correctAnswer,
          ),
          StatsSection(
            logic: logic,
            correctAnswer: widget.correctAnswer,
            totalQuestions: widget.totalQuestions,
          ),
          DetailedAnalysisSection(
            quiz: widget.quiz,
            selectedAnswer: widget.selectedAnswer,
          ),
          RetryButtonSection(),
        ],
      ),
    );
  }
}
