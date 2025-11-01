import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/widgets/Cutstom_Appbar.dart';
import 'package:quizapp/features/AddQuizzes/presentation/addQuizzesview.dart';
import 'package:quizapp/features/ManageQuizes/presentation/view/manageQuizesbody.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';

class ManageQuizeview extends StatelessWidget {
  const ManageQuizeview({super.key, this.catogeryId, this.Catogery});
  final String? catogeryId;
  final Catogorey? Catogery;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppbar(
        text: 'All Quizes',
        OnTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddQuizzesview(
                catogeryId: catogeryId,
                CatogeryName: Catogery?.name,
              ),
            ),
          );
        },
        iconData: Icons.add_circle_outline,
      ),
      body: Managequizesbody(catogeryId: catogeryId),
    );
  }
}
