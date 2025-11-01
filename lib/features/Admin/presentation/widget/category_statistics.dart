import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';

class CategoryStatistics extends StatelessWidget {
  final List<dynamic> categoryData;
  const CategoryStatistics({super.key, required this.categoryData});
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
                Icon(Icons.pie_chart_rounded, size: 24),
                SizedBox(width: SizeConfig.defaultSize! * 2),
                CustomText(
                  title: 'Category Statistics',
                  style: Styles.textStyle1,
                ),
              ],
            ),
            SizedBox(height: SizeConfig.defaultSize! * 2),

            /// List of categories
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: categoryData.length,
              itemBuilder: (context, index) {
                final category = categoryData[index];
                final totalQuizzes = categoryData.fold<int>(
                  0,
                  (sum, item) => sum + (item['count'] as int),
                );
                final percentage = totalQuizzes > 0
                    ? (category['count'] as int) / totalQuizzes * 100
                    : 0.0;

                return Padding(
                  padding: EdgeInsets.only(bottom: SizeConfig.defaultSize! * 2),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              title: category['name'] as String,
                              style: Styles.textStyle5,
                            ),
                            SizedBox(height: SizeConfig.defaultSize! * 0.5),
                            CustomText(
                              title:
                                  '${category['count']} ${(category['count']) as int == 1 ? 'quiz' : 'quizzes'}',
                              style: Styles.textStyle5,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.defaultSize! * 2,
                          vertical: SizeConfig.defaultSize! * 1,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).primaryColor.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: CustomText(
                          title: '${percentage.toStringAsFixed(1)}%',
                          style: Styles.textStyle5,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
