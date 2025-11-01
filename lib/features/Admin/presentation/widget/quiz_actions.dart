import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/ManageQuizes/presentation/manageQuizeview.dart';
import 'package:quizapp/features/Admin/presentation/widget/Dashboaedcard.dart';
import 'package:quizapp/features/Managecatogery/presentation/Managecatogeryview.dart';
class QuizActions extends StatelessWidget {
  const QuizActions({super.key});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.speed_rounded,
                  // color: Theme.of(context).primaryColor.withOpacity(0.6),
                  size: 24,
                ),
                SizedBox(width: SizeConfig.defaultSize! * 2),
                CustomText(title: 'Quiz Actions', style: Styles.textStyle1),
              ],
            ),
            SizedBox(height: SizeConfig.defaultSize! * 2),
            GridView.count(
              shrinkWrap: true,
              // physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: SizeConfig.defaultSize! * 2,
              crossAxisSpacing: SizeConfig.defaultSize! * 2,
              childAspectRatio: 0.9,
              children: [
                Dashboaedcard(
                  context,
                  ' Quiz',
                  () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ManageQuizeview(),
                    ),
                  );
                },
                  Icons.quiz_rounded,
                ),
                Dashboaedcard(context, ' Categories', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Managecatogeryview(),
                    ),
                  );
                }, Icons.category_rounded),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
