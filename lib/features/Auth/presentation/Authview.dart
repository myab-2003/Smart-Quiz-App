import 'package:flutter/material.dart';
import 'package:quizapp/features/Auth/presentation/view/Authbody.dart';

class AuthView extends StatelessWidget {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(resizeToAvoidBottomInset: false, body: AuthBody());
  }
}
