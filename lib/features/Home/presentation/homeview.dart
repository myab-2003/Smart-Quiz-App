import 'package:flutter/material.dart';
import 'package:quizapp/features/Home/presentation/view/homebody.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: HomeBody(),
    );
  }
}