import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';
import 'package:quizapp/features/QuizResult/Data/Logic/QuizResult_logic.dart';

class ResultHeaderSection extends StatelessWidget {
  const ResultHeaderSection({
    super.key,
    required this.logic,
    required this.quiz,
    required this.totalQuestions,
    required this.correctAnswer,
  });
  final QuizResultLogic logic;
  final Quiz quiz;
  final int totalQuestions;
  final int correctAnswer;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).primaryColor,
            Theme.of(context).primaryColor.withOpacity(0.8),
          ],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: SizeConfig.defaultSize! * 5),
          Padding(
            padding: EdgeInsets.all(SizeConfig.defaultSize! * 1.5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  onPressed: () => Navigator.pop(context),
                ),
                CustomText(title: 'Quiz Result', style: Styles.textStyle2),
                SizedBox(width: SizeConfig.defaultSize! * 5),
              ],
            ),
          ),
          SizedBox(height: SizeConfig.defaultSize! * 1),
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(SizeConfig.defaultSize! * 1.5),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  shape: BoxShape.circle,
                ),
                child: CircularPercentIndicator(
                  radius: SizeConfig.defaultSize! * 8,
                  lineWidth: 15,
                  percent: logic.score,
                  animation: true,
                  animationDuration: 1500,
                  center: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomText(
                        title: '${logic.percentage}%',
                        style: Styles.textStyle6,
                      ),
                      CustomText(
                        title: logic.score.toStringAsFixed(2),
                        style: Styles.textStyle8,
                      ),
                    ],
                  ),
                  circularStrokeCap: CircularStrokeCap.round,
                  backgroundColor: Kgreycolor,
                  progressColor: logic.scoreColor,
                ),
              ),
            ],
          ).animate().scale(duration: const Duration(milliseconds: 800)),
          SizedBox(height: SizeConfig.defaultSize! * 1),
          Container(
            margin: EdgeInsets.all(SizeConfig.defaultSize! * 1),
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.defaultSize! * 1.5,
              vertical: SizeConfig.defaultSize! * 1.5,
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Kblackcolor.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  logic.performanceIcon,
                  color: logic.scoreColor,
                  size: SizeConfig.defaultSize! * 3,
                ),
                SizedBox(width: SizeConfig.defaultSize! * 1),
                CustomText(
                  title: logic.performanceMessage,
                  style: Styles.textStyle8.copyWith(color: logic.scoreColor),
                ),
              ],
            ),
          ).animate().scaleY(
            begin: 0.3,
            duration: const Duration(milliseconds: 500),
            delay: const Duration(milliseconds: 200),
          ),
          SizedBox(height: SizeConfig.defaultSize! * 3),
        ],
      ),
    );
  }
}
