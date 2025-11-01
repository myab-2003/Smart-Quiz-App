import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/theme_toggle_button.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';

class CustomHeader extends StatelessWidget {
  const CustomHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(title: 'Welcome 👋 ! ', style: Styles.textStyle6),
                ThemeToggleButton(),
              ],
            );
  }
}