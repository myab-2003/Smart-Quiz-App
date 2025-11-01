import 'package:flutter/material.dart';
import 'package:quizapp/features/AddQuizzes/data/model/question_form_item.dart';
import 'package:quizapp/features/Home/Data/Model/question.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';

class EditQuizState {
  final Quiz quiz;
  final formKey = GlobalKey<FormState>();

  late TextEditingController titleController;
  late TextEditingController timeLimitController;
  late List<QuestionFormItem> questionItems;
  String? selectedCategoryId;
  bool isLoading = false;

  EditQuizState(this.quiz) {
    _initData();
  }

  void _initData() {
    selectedCategoryId = quiz.catogeryId;
    titleController = TextEditingController(text: quiz.title);
    timeLimitController = TextEditingController(
      text: quiz.timelimit.toString(),
    );
    questionItems = quiz.questions.map((q) {
      return QuestionFormItem(
        questionController: TextEditingController(text: q.text),
        optionControllers: q.options
            .map((o) => TextEditingController(text: o))
            .toList(),
        correctOptionIndex: q.correctoptiopn,
      );
    }).toList();
  }

  List<Question> buildQuestions() {
    return questionItems.map((item) {
      return Question(
        text: item.questionController.text.trim(),
        options: item.optionControllers.map((e) => e.text.trim()).toList(),
        correctoptiopn: item.correctOptionIndex,
      );
    }).toList();
  }

  void dispose() {
    titleController.dispose();
    timeLimitController.dispose();
    for (var q in questionItems) {
      q.dispose();
    }
  }
}
