import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/features/AddQuizzes/Data/controller/add_quizzes_controller.dart';
import 'package:quizapp/features/AddQuizzes/data/model/question_form_item.dart';
import 'package:quizapp/features/AddQuizzes/presentation/widget/questions_section.dart';
import 'package:quizapp/features/AddQuizzes/presentation/widget/quiz_details_section.dart';
import 'package:quizapp/features/AddQuizzes/presentation/widget/save_quiz_button.dart';
class AddQuizzesBody extends StatefulWidget {
  final String? categoryId;
  final String? CatogeryName;
  const AddQuizzesBody({super.key, this.categoryId, this.CatogeryName});
  @override
  State<AddQuizzesBody> createState() => _AddQuizzesBodyState();
}
class _AddQuizzesBodyState extends State<AddQuizzesBody> {
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final timeLimitController = TextEditingController();
  final controller = AddQuizzesController();
  String? selectedCategoryId;
  bool isLoading = false;
  final List<QuestionFormItem> questionItems = [];
  @override
  void initState() {
    super.initState();
    selectedCategoryId = widget.categoryId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        questionItems.add(controller.createQuestionItem());
      });
    });
  }
  void _addQuestion() {
    setState(() {
      questionItems.add(controller.createQuestionItem());
    });
  }
  void _removeQuestion(int index) {
    setState(() {
      controller.disposeQuestionItem(questionItems[index]);
      questionItems.removeAt(index);
    });
  }
  @override
  void dispose() {
    titleController.dispose();
    timeLimitController.dispose();
    for (final item in questionItems) {
      item.dispose();
    }
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
        children: [
          QuizDetailsSection(
            titleController: titleController,
            timeLimitController: timeLimitController,
            selectedCategoryId: selectedCategoryId,
            onCategoryChanged: (val) =>
                setState(() => selectedCategoryId = val),
          ),
          SizedBox(height: SizeConfig.defaultSize! * 2),
          // مرّر وظائف الإضافة/الحذف من هنا — لا تتعامل الكنترولر مع setState
          QuestionsSection(
            questionItems: questionItems,
            onAddQuestion: _addQuestion,
            onRemoveQuestion: _removeQuestion,
            setStateCallback: (fn) => setState(fn),
          ),
          SizedBox(height: SizeConfig.defaultSize! * 2),
          SaveQuizButton(
            isLoading: isLoading,
            onPressed: () {
              controller.handleSaveQuiz(
                context: context,
                formKey: formKey,
                titleController: titleController,
                timeLimitController: timeLimitController,
                selectedCategoryId: selectedCategoryId,
                questionItems: questionItems,
                setLoading: (v) => setState(() => isLoading = v),
              );
            },
          ),
        ],
      ),
    );
  }
}
