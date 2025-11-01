import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/core/Utils/widgets/textbutton.dart';

class ConfirmDeleteDialog extends StatelessWidget {
  const ConfirmDeleteDialog({super.key});
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Theme.of(context).primaryColor.withOpacity(0.3),
      title: CustomText(title: 'Delete Category', style: Styles.textStyle8),
      content: CustomText(
        title: 'Are you sure you want to delete this category?',
        style: Styles.textStyle1,
      ),
      actions: [
        MainTextButton(
          onTap: () => Navigator.pop(context, false),
          title: 'Cancel',
          color: Kgreycolor,
        ),
        MainTextButton(
          onTap: () => Navigator.pop(context, true),
          title: 'Delete',
          color: Colors.redAccent,
        ),
      ],
    );
  }
}
