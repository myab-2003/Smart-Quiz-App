import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/core/Utils/widgets/textbutton.dart';

Future<bool> showDiscardDialog(BuildContext context) async {
  return await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Theme.of(context).primaryColor.withOpacity(0.3),
          title: const CustomText(
            title: 'Discard changes?',
            style: Styles.textStyle8,
          ),
          content: const CustomText(
            title:
                'You have unsaved changes. Do you want to discard them and leave?',
            style: Styles.textStyle1,
          ),
          actions: [
            MainTextButton(
              onTap: () => Navigator.pop(context, false),
              title: 'Cancel',
              color: Kgreycolor,
            ),
            SizedBox(height: SizeConfig.defaultSize! * 1),
            MainTextButton(
              onTap: () => Navigator.pop(context, true),
              title: 'Discard',
              color: Colors.redAccent,
            ),
          ],
        ),
      ) ??
      false;
}
