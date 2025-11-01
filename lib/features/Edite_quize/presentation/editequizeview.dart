import 'package:flutter/material.dart';
import 'package:quizapp/features/Edite_quize/presentation/view/editequizebody.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';
import 'package:quizapp/core/Utils/widgets/Cutstom_Appbar.dart';

class EditeQuizeView extends StatelessWidget {
  const EditeQuizeView({super.key, required this.quiz});
  final Quiz quiz;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(text: 'Edit Quiz'),
      body: Editequizebody(quiz: quiz),
    );
  }
}
