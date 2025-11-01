import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
Widget buildStatecard(String title, String value, Color color, IconData icon , BuildContext context) {
  return Card(
    child: Padding(
      padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              // color: Theme.of(context).primaryColor.withOpacity(0.6),
              size: 30,
            ),
          ),
          SizedBox(height: SizeConfig.defaultSize! * 2),
          CustomText(
            title: value,
            style: Styles.textStyle4.copyWith(
              // color: Theme.of(context).primaryColor,
            ),
          ),
          SizedBox(height: SizeConfig.defaultSize! * 2),
          CustomText(
            title: title,
            style: Styles.textStyle5.copyWith(
              // color: Theme.of(context).primaryColor,
            ),
          ),
        ],
      ),
    ),
  );
}
