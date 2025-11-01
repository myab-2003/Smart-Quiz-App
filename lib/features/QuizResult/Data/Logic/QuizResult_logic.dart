import 'package:flutter/material.dart';
import 'package:quizapp/features/QuizResult/Data/Logic/performance_icon.dart';
import 'package:quizapp/features/QuizResult/Data/Logic/performance_message.dart';
import 'package:quizapp/features/QuizResult/Data/Logic/score_color.dart';


class QuizResultLogic {
  final int totalQuestions;
  final int correctAnswer;

  QuizResultLogic(this.totalQuestions, this.correctAnswer);

  double get score => correctAnswer / totalQuestions;
  int get percentage => (score * 100).round();

  IconData get performanceIcon => getPerformanceIcon(score);
  Color get scoreColor => getScoreColor(score);
  String get performanceMessage => getPerformanceMessage(score);
}
