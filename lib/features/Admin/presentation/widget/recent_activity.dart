import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Admin/presentation/widget/formateDateTime.dart';

class RecentActivity extends StatelessWidget {
  final List<DocumentSnapshot> lastquizzes;
  const RecentActivity({super.key, required this.lastquizzes});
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
                  Icons.history_rounded,
                  // color: Theme.of(context).primaryColor.withOpacity(0.6),
                  size: 24,
                ),
                SizedBox(width: SizeConfig.defaultSize! * 2),
                CustomText(title: 'Recent Activity', style: Styles.textStyle1),
              ],
            ),
            SizedBox(height: SizeConfig.defaultSize! * 2),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: lastquizzes.length,
              itemBuilder: (context, index) {
                final data =
                    lastquizzes[index].data() as Map<String, dynamic>? ?? {};
                final title = data['title'] ?? 'Untitled';
                DateTime? createdAt;
                final raw = data['createdAt'];
                if (raw is Timestamp) {
                  createdAt = raw.toDate();
                } else if (raw is DateTime) {
                  createdAt = raw;
                } else if (raw is String) {
                  try {
                    createdAt = DateTime.parse(raw);
                  } catch (_) {}
                }
                final createdAtText = createdAt != null
                    ? formateDateTime(createdAt)
                    : 'Just now';
                return Padding(
                  padding: EdgeInsets.only(bottom: SizeConfig.defaultSize! * 2),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).primaryColor.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.quiz_rounded,
                          // color: Theme.of(
                          //   context,
                          // ).primaryColor.withOpacity(0.6),
                          size: 20,
                        ),
                      ),
                      SizedBox(width: SizeConfig.defaultSize! * 2),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(title: title, style: Styles.textStyle5),
                            SizedBox(height: SizeConfig.defaultSize! * 0.5),
                            CustomText(
                              title: 'Created on $createdAtText',
                              style: Styles.textStyle5,
                            ),
                          ],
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
