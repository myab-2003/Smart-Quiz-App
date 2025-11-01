import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/widgets/Snackbar.dart';
import 'package:quizapp/features/AddQuizzes/data/model/question_form_item.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';
import '../Model/edit_quiz_state.dart';
import '../Model/edit_quiz_service.dart';
class EditQuizController {
  final BuildContext context;
  final void Function(VoidCallback fn) updateUI;
  late EditQuizState state;
  final EditQuizService service = EditQuizService();
  EditQuizController(Quiz quiz, this.context, this.updateUI) {
    state = EditQuizState(quiz);
  }
  void onCategoryChanged(String? value) {
    updateUI(() => state.selectedCategoryId = value);
  }
  void addQuestion() {
    updateUI(() {
      state.questionItems.add(
        QuestionFormItem(
          questionController: TextEditingController(),
          optionControllers: List.generate(4, (_) => TextEditingController()),
          correctOptionIndex: 0,
        ),
      );
    });
  }
  void removeQuestion(int index) {
    updateUI(() {
      if (state.questionItems.length > 1) {
        state.questionItems[index].dispose();
        state.questionItems.removeAt(index);
      } else {
        showCustomSnackBar(
          context,
          message: 'Quiz must have at least one question.',
          backgroundColor: Colors.redAccent,
        );
      }
    });
  }
  Future<void> updateQuiz() async {
    if (!state.formKey.currentState!.validate()) return;

    updateUI(() => state.isLoading = true);

    try {
      final updatedQuiz = state.quiz.copyWith(
        title: state.titleController.text.trim(),
        timelimit: int.parse(state.timeLimitController.text.trim()),
        catogeryid: state.selectedCategoryId,
        questions: state.buildQuestions(),
      );
      await service.updateQuiz(updatedQuiz);
      showCustomSnackBar(
        context,
        message: 'Quiz updated successfully ✅',
        backgroundColor: Colors.green,
      );
      Navigator.pop(context);
    } catch (e) {
      showCustomSnackBar(
        context,
        message: 'Failed to update quiz: $e',
        backgroundColor: Colors.redAccent,
      );
    } finally {
      updateUI(() => state.isLoading = false);
    }
  }
  void dispose() => state.dispose();
}
