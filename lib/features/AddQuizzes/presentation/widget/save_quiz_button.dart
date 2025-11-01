import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/Custom_button.dart';

class SaveQuizButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onPressed;

  const SaveQuizButton({
    super.key,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: MainCustombuttons(
        buttonname: isLoading ? 'Saving...' : 'Save Quiz',
        textstyle: Styles.textStyle8,
        OnTap: isLoading ? () {} : onPressed,
      ),
    );
  }
}
