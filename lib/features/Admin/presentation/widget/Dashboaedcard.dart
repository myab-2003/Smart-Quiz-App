import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';

Widget Dashboaedcard(
  BuildContext context,
  String title,
  VoidCallback onTap,
  IconData icon,
) {
  return Card(
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                // color: Theme.of(context).primaryColor.withOpacity(0.6),
                size: 20,
              ),
            ),
            SizedBox(height: SizeConfig.defaultSize! * 1),
            CustomText(
              title: title,
              style: Styles.textStyle5.copyWith(
                // color: Theme.of(context).primaryColor,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
