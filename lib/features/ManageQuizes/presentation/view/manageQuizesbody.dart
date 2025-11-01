import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/widgets/search_field.dart';
import 'package:quizapp/features/ManageQuizes/Data/controller/manage_quizzes_controller.dart';
import 'package:quizapp/features/ManageQuizes/presentation/widget/category_dropdown.dart';
import 'package:quizapp/features/ManageQuizes/presentation/widget/quiz_list_view.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';

class Managequizesbody extends StatefulWidget {
  const Managequizesbody({super.key, this.catogeryId});
  final String? catogeryId;
  @override
  State<Managequizesbody> createState() => _ManagequizesbodyState();
}

class _ManagequizesbodyState extends State<Managequizesbody> {
  final TextEditingController searchController = TextEditingController();
  final ManageQuizzesController controller = ManageQuizzesController();

  String searchQuery = "";
  String? selectedCategoryId;
  List<Catogorey> categories = [];
  Catogorey? initialCategory;
  @override
  void initState() {
    super.initState();
    controller.fetchCategories(widget.catogeryId).then((result) {
      setState(() {
        categories = result['categories'];
        initialCategory = result['initialCategory'];
        selectedCategoryId = result['selectedCategoryId'];
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: SizeConfig.defaultSize! * 3),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.defaultSize! * 2,
          ),
          child: SearchTextfeild(
            controller: searchController,
            hint: 'Search Quizzes',
            prefixIcon: IconButton(
              onPressed: () {},
              icon: Icon(Icons.search, color: Theme.of(context).primaryColor),
            ),
            onChanged: (value) =>
                setState(() => searchQuery = value.toLowerCase()),
          ),
        ),
        SizedBox(height: SizeConfig.defaultSize! * 2),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.defaultSize! * 2,
          ),
          child: CategoryDropdown(
            categories: categories,
            initialCategory: initialCategory,
            selectedCategoryId: selectedCategoryId,
            onChanged: (value) => setState(() => selectedCategoryId = value),
          ),
        ),
        SizedBox(height: SizeConfig.defaultSize! * 2),
        Expanded(
          child: QuizListView(
            stream: controller.getQuizzesStream(
              selectedCategoryId ?? widget.catogeryId,
            ),
            searchQuery: searchQuery,
            firestore: controller.firestore,
            catogeryId: selectedCategoryId ?? widget.catogeryId,
          ),
        ),
      ],
    );
  }
}
