import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';

class ToggleButton extends StatelessWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const ToggleButton({
    super.key,
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: SizeConfig.defaultSize! * 6,
        width: SizeConfig.defaultSize! * 12,
        decoration: BoxDecoration(
          color: isActive ? Kpurplecolor : Colors.transparent,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Center(
          child: CustomText(
            title: title,
            style: isActive
                ? Styles.textStyle8.copyWith(
                    color: Kwhitecolor.withOpacity(0.6),
                  )
                : Styles.textStyle8,
          ),
        ),
      ),
    );
  }
}
