import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/widgets/Snackbar.dart';
import 'package:quizapp/features/Categoryhome/Data/Repo/quiz_repository.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';

class QuizLoader {
  final QuizRepository _quizRepository = QuizRepository();

  Future<List<Quiz>> loadQuizzes({
    required BuildContext context,
    required String categoryId,
  }) async {
    try {
      final data = await _quizRepository.fetchQuizzes(categoryId);
      return data;
    } catch (e) {
      showCustomSnackBar(
        context,
        message: 'Failed to load quizzes',
        backgroundColor: Colors.redAccent,
      );
      return [];
    }
  }
}
