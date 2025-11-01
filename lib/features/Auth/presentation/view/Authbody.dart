import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/features/Auth/presentation/widget/SocialAuth.dart';
import 'package:quizapp/features/Auth/presentation/widget/completeAuth.dart';

class AuthBody extends StatelessWidget {
  const AuthBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CompleteAuth(),
        SizedBox(height: SizeConfig.defaultSize! * 2),
        GoogleAuth(),
      ],
    );
  }
}
