import 'dart:async';
import 'package:flutter/material.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';

class QuizController {
  final Quiz quiz;
  final VoidCallback onTimeUp;
  final Function() onUpdate;

  late Timer _timer;
  int currentQuestionIndex = 0;
  int totalMinutes = 0;
  int remainingMinutes = 0;
  int remainingSeconds = 0;
  Map<int, int> selectedAnswers = {};

  QuizController({
    required this.quiz,
    required this.onTimeUp,
    required this.onUpdate,
  }) {
    totalMinutes = quiz.timelimit;
    remainingMinutes = totalMinutes;
    remainingSeconds = 0;
    startTimer();
  }

  // ⏱️ Timer logic
  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        remainingSeconds--;
      } else {
        if (remainingMinutes > 0) {
          remainingMinutes--;
          remainingSeconds = 59;
        } else {
          timer.cancel();
          onTimeUp();
        }
      }
      onUpdate();
    });
  }

  // 🧩 Select answer for the current question
  void selectAnswer(int optionIndex) {
    if (selectedAnswers[currentQuestionIndex] == null) {
      selectedAnswers[currentQuestionIndex] = optionIndex;
      onUpdate();
    }
  }

  // ⏭️ Move to next question
  void nextQuestion(PageController controller) {
    if (currentQuestionIndex < quiz.questions.length - 1) {
      currentQuestionIndex++; // ✅ Fix: move to next question index
      controller.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
      onUpdate(); // ✅ Refresh UI after index change
    } else {
      // ✅ Last question: end quiz
      onTimeUp();
    }
  }

  // 🧮 Calculate quiz score
  int calculateScore() {
    int correctAnswer = 0;
    for (int i = 0; i < quiz.questions.length; i++) {
      final selected = selectedAnswers[i];
      if (selected == quiz.questions[i].correctoptiopn) {
        correctAnswer++;
      }
    }
    return correctAnswer;
  }

  // 🧹 Dispose timer
  void dispose() {
    _timer.cancel();
  }

  // 🎨 Timer color logic
  Color getTimerColor() {
    double timeProgress =
        1 - ((remainingMinutes * 60 + remainingSeconds) / (totalMinutes * 60));
    if (timeProgress > 0.8) return Colors.redAccent;
    if (timeProgress > 0.6) return Colors.orange;
    if (timeProgress > 0.4) return Colors.green;
    return Colors.lightGreen;
  }
}
