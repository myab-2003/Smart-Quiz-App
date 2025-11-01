import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/constants.dart';

Widget buildStateCard(
  BuildContext context,
  String title,
  String value,
  Color color,
  IconData icon,
) {
  return Container(
    padding: EdgeInsets.all(SizeConfig.defaultSize! * 1),
    decoration: BoxDecoration(
      color: Theme.of(context).primaryColor,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(color: Kgreycolor, blurRadius: 5, offset: const Offset(2, 0)),
      ],
    ),
    child: Column(
      children: [
        Icon(icon, color: color, size: 30),
        SizedBox(height: SizeConfig.defaultSize! * 1),
        CustomText(
          title: value,
          style: Styles.textStyle4.copyWith(color: color),
        ),
        SizedBox(height: SizeConfig.defaultSize! * 1),
        CustomText(title: title, style: Styles.textStyle1),
      ],
    ),
  ).animate().scale(
    duration: const Duration(milliseconds: 500),
    delay: const Duration(milliseconds: 300),
  );
}
