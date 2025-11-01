import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';

class MainTextButton extends StatelessWidget {
  const MainTextButton({
    super.key,
    required this.title,
    required this.onTap,
    this.color,
  });
  final String title;
  final VoidCallback onTap;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: CustomText(
        title: title,
        style: Styles.textStyle1.copyWith(color: color),
      ),
    );
  }
}
