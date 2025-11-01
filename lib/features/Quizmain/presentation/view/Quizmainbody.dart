import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/widgets/Snackbar.dart';
import 'package:quizapp/features/QuizResult/presentation/QuizResultView.dart';
import 'package:quizapp/features/Quizmain/Data/Controller/quiz_controller.dart';
import 'package:quizapp/features/Quizmain/presentation/widget/quiz_header.dart';
import 'package:quizapp/features/Quizmain/presentation/widget/quiz_question_card.dart';

class QuizMainBody extends StatefulWidget {
  const QuizMainBody({super.key, required this.quiz});
  final dynamic quiz;
  @override
  State<QuizMainBody> createState() => _QuizMainBodyState();
}

class _QuizMainBodyState extends State<QuizMainBody> {
  late QuizController controller;
  final PageController _pageController = PageController();
  @override
  void initState() {
    super.initState();
    controller = QuizController(
      quiz: widget.quiz,
      onTimeUp: _completeQuiz,
      onUpdate: () => setState(() {}),
    );
  }
  void _completeQuiz() {
    controller.dispose();
    final int correctAnswers = controller.calculateScore();
    showCustomSnackBar(
      context,
      message: 'Quiz Completed 🎉',
      backgroundColor: Colors.green,
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => QuizResultView(
          quiz: widget.quiz,
          correctAnswer: correctAnswers,
          totalQuestions: widget.quiz.questions.length,
          selectedAnswer: controller.selectedAnswers,
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          QuizHeader(controller: controller),
          SizedBox(height: SizeConfig.defaultSize! * 1),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.quiz.questions.length,
              itemBuilder: (context, index) {
                return QuestionCards(
                  question: controller.quiz.questions[index],
                  index: index,
                  controller: controller,
                  pageController: _pageController,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
