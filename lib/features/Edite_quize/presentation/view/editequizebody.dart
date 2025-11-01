import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/features/Edite_quize/Data/Controller/edit_quiz_controller.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';
import '../widget/edit_quiz_details_section.dart';
import '../widget/edit_questions_section.dart';
import '../widget/edit_save_button.dart';
class Editequizebody extends StatefulWidget {
  const Editequizebody({super.key, required this.quiz});
  final Quiz quiz;
  @override
  State<Editequizebody> createState() => _EditequizebodyState();
}
class _EditequizebodyState extends State<Editequizebody> {
  late final EditQuizController controller;
  @override
  void initState() {
    super.initState();
    controller = EditQuizController(widget.quiz, context, setState);
  }
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.state.formKey,
      child: ListView(
        padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
        children: [
          EditQuizDetailsSection(
            titleController: controller.state.titleController,
            timeLimitController: controller.state.timeLimitController,
            selectedCategoryId: controller.state.selectedCategoryId,
            onCategoryChanged: controller.onCategoryChanged,
          ),
          SizedBox(height: SizeConfig.defaultSize! * 2),
          EditQuestionsSection(
            questionItems: controller.state.questionItems,
            onAddQuestion: controller.addQuestion,
            onRemoveQuestion: controller.removeQuestion,
            setStateCallback: controller.updateUI,
          ),
          SizedBox(height: SizeConfig.defaultSize! * 2),
          EditSaveButton(
            isLoading: controller.state.isLoading,
            onPressed: controller.updateQuiz,
          ),
        ],
      ),
    );
  }
}
