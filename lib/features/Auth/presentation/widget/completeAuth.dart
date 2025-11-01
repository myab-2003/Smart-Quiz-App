import 'package:flutter/material.dart';

import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/features/Auth/presentation/widget/Completebody.dart';
class CompleteAuth extends StatelessWidget {
  const CompleteAuth({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: SizeConfig.defaultSize! * 65,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).primaryColor,
            Theme.of(context).primaryColor.withOpacity(0.8),
          ],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(50),
          bottomRight: Radius.circular(50),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
        child: Completebody(),
    ));
  }
}
