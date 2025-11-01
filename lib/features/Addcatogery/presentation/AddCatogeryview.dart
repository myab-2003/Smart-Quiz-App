import 'package:flutter/material.dart';
import 'package:quizapp/features/Addcatogery/presentation/view/AddCatogerybody.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';
import 'package:quizapp/core/Utils/widgets/Cutstom_Appbar.dart';

class AddCatogeryView extends StatelessWidget {
  const AddCatogeryView({super.key, this.catogery});
  final Catogorey? catogery;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppbar(
        text: catogery != null ? 'Edit Category' : 'Add Category',
      ),
      body: Addcatogerybody(catogery: catogery),
    );
  }
}
