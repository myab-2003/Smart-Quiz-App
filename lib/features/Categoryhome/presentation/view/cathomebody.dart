import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/widgets/custom_loading_indicator.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/features/Categoryhome/Data/Logic/quiz_loader.dart';
import 'package:quizapp/features/Categoryhome/presentation/widget/category_app_bar.dart';
import 'package:quizapp/features/Categoryhome/presentation/widget/empty_quiz_widget.dart';
import 'package:quizapp/features/Categoryhome/presentation/widget/quiz_list.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';
class CatHomeBody extends StatefulWidget {
  const CatHomeBody({super.key, this.category});
  final Catogorey? category;
  @override
  State<CatHomeBody> createState() => _CatHomeBodyState();
}
class _CatHomeBodyState extends State<CatHomeBody> {
  final QuizLoader _quizLoader = QuizLoader();
  bool isLoading = true;
  List<Quiz> quizzes = [];
  @override
  void initState() {
    super.initState();
    _loadQuizzes();
  }
  Future<void> _loadQuizzes() async {
    final data = await _quizLoader.loadQuizzes(
      context: context,
      categoryId: widget.category!.id,
    );
    setState(() {
      quizzes = data;
      isLoading = false;
    });
  }
  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return CustomLoadingIndicator(num: SizeConfig.defaultSize! * 15);
    }

    if (quizzes.isEmpty) {
      return const EmptyQuizWidget();
    }
    return CustomScrollView(
      slivers: [
        CategoryAppBar(category: widget.category!),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.defaultSize! * 0.75,
            ),
            child: QuizList(quizzes: quizzes),
          ),
        ),
      ],
    );
  }
}
