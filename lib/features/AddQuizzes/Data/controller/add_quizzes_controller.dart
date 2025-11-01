// features/AddQuizzes/Data/controller/add_quizzes_controller.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/widgets/Snackbar.dart';
import 'package:quizapp/features/AddQuizzes/data/model/question_form_item.dart';
import 'package:quizapp/features/Home/Data/Model/question.dart';

class AddQuizzesController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  /// فقط ينشئ ويرجع كائن QuestionFormItem جديد — لا يعمل setState ولا يتعامل مع UI
  QuestionFormItem createQuestionItem() {
    return QuestionFormItem(
      questionController: TextEditingController(),
      optionControllers: List.generate(4, (_) => TextEditingController()),
      correctOptionIndex: 0,
    );
  }

  /// حذف وحرق الموارد (dispose) ليس من واجب الكنترولر هنا؛
  /// لكن نترك دالة مساعدة إن احتجت تستدعيها
  void disposeQuestionItem(QuestionFormItem item) {
    item.dispose();
  }

  Future<void> handleSaveQuiz({
    required BuildContext context,
    required GlobalKey<FormState> formKey,
    required TextEditingController titleController,
    required TextEditingController timeLimitController,
    required String? selectedCategoryId,
    required List<QuestionFormItem> questionItems,
    required Function(bool) setLoading,
  }) async {
    if (!formKey.currentState!.validate()) return;

    if (selectedCategoryId == null) {
      showCustomSnackBar(
        context,
        message: 'Please select a category',
        backgroundColor: Colors.redAccent,
      );
      return;
    }

    setLoading(true);
    try {
      final questions = questionItems
          .map(
            (item) => Question(
              text: item.questionController.text.trim(),
              options: item.optionControllers
                  .map((e) => e.text.trim())
                  .toList(),
              correctoptiopn: item.correctOptionIndex,
            ),
          )
          .toList();

      final newDoc = firestore.collection('quizzes').doc();
      await newDoc.set({
        'id': newDoc.id,
        'catogeryId': selectedCategoryId,
        'title': titleController.text.trim(),
        'timelimit': int.parse(timeLimitController.text.trim()),
        'questions': questions.map((q) => q.toJson()).toList(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (context.mounted) {
        showCustomSnackBar(
          context,
          message: 'Quiz added successfully',
          backgroundColor: Colors.green,
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (context.mounted) {
        showCustomSnackBar(
          context,
          message: 'Error adding quiz: $e',
          backgroundColor: Colors.redAccent,
        );
      }
    } finally {
      setLoading(false);
    }
  }
}
