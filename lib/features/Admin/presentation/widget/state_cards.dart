import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/features/Admin/presentation/widget/buildStatecard.dart';

class StateCards extends StatelessWidget {
  final Map<String, dynamic> stats;
  const StateCards({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: buildStatecard(
            'Total categories',
            stats['totalCategories'].toString(),
            Theme.of(context).primaryColor.withOpacity(0.3),
            Icons.category_rounded,
            context,
          ),
        ),
        SizedBox(width: SizeConfig.defaultSize! * 2),
        Expanded(
          child: buildStatecard(
            'Total Quizes',
            stats['totalQuizzes'].toString(),
            Theme.of(context).primaryColor.withOpacity(0.3),
            Icons.quiz_rounded,
            context,
          ),
        ),
      ],
    );
  }
}
