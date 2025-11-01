import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/theme_toggle_button.dart';
import 'package:quizapp/core/Utils/widgets/custom_loading_indicator.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Admin/Data/Model/statisticsStream.dart';
import 'package:quizapp/features/Admin/presentation/widget/category_statistics.dart';
import 'package:quizapp/features/Admin/presentation/widget/quiz_actions.dart';
import 'package:quizapp/features/Admin/presentation/widget/recent_activity.dart';
import 'package:quizapp/features/Admin/presentation/widget/state_cards.dart';

class AdminBoody extends StatefulWidget {
  const AdminBoody({super.key});
  @override
  State<AdminBoody> createState() => _AdminBoodyState();
}

class _AdminBoodyState extends State<AdminBoody> {
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Map<String, dynamic>>(
      stream: statisticsStream(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CustomLoadingIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: CustomText(
              title: 'An error occurred',
              style: Styles.textStyle6,
            ),
          );
        }
        final stats = snapshot.data!;
        final categoryData = stats['catogeryData'];
        final lastQuizzes = stats['lastQuizzes'];
        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      title: 'Welcome Admin ',
                      style: Styles.textStyle4,
                    ),
                    ThemeToggleButton(),
                  ],
                ),
                SizedBox(height: SizeConfig.defaultSize! * 1),
                CustomText(
                  title: "Here's your quiz application overview",
                  style: Styles.textStyle3.copyWith(color: Colors.grey),
                ),
                SizedBox(height: SizeConfig.defaultSize! * 2),

                /// --- State Cards ---
                StateCards(stats: stats),
                SizedBox(height: SizeConfig.defaultSize! * 1),

                /// --- Category Statistics ---
                CategoryStatistics(categoryData: categoryData),
                SizedBox(height: SizeConfig.defaultSize! * 1),

                /// --- Recent Activity ---
                RecentActivity(lastquizzes: lastQuizzes),
                SizedBox(height: SizeConfig.defaultSize! * 1),

                /// --- Quiz Actions ---
                const QuizActions(),
              ],
            ),
          ),
        );
      },
    );
  }
}
