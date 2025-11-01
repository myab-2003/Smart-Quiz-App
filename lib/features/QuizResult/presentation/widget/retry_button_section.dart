import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';

class RetryButtonSection extends StatelessWidget {
  const RetryButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: SizeConfig.defaultSize! * 2,
        left: SizeConfig.defaultSize! * 6,
        right: SizeConfig.defaultSize! * 6,
        bottom: SizeConfig.defaultSize! * 2,
      ),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.refresh, size: 30),
              label: CustomText(title: 'Try Again', style: Styles.textStyle8),
            ),
          ),
        ],
      ),
    );
  }
}
