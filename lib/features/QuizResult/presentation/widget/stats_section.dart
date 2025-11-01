import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/features/QuizResult/Data/Logic/QuizResult_logic.dart';
import 'package:quizapp/features/QuizResult/Data/Model/build_state_card.dart';


class StatsSection extends StatelessWidget {
  const StatsSection({
    super.key,
    required this.logic,
    required this.correctAnswer,
    required this.totalQuestions,
  });

  final QuizResultLogic logic;
  final int correctAnswer;
  final int totalQuestions;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(SizeConfig.defaultSize! * 1.5),
      child: Row(
        children: [
          Expanded(
            child: buildStateCard(
              context,
              'Correct',
              correctAnswer.toString(),
              Colors.green,
              Icons.check_circle,
            ),
          ),
          SizedBox(width: SizeConfig.defaultSize! * 2),
          Expanded(
            child: buildStateCard(
              context,
              'Incorrect',
              (totalQuestions - correctAnswer).toString(),
              Colors.redAccent,
              Icons.cancel,
            ),
          ),
        ],
      ),
    );
  }
}
