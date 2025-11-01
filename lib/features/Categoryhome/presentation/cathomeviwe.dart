import 'package:flutter/material.dart';
import 'package:quizapp/features/Categoryhome/presentation/view/cathomebody.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';

class Cathomeviwe extends StatelessWidget {
   const Cathomeviwe({super.key , this.category});
    final Catogorey? category;
  @override
  Widget build(BuildContext context) {
    return Scaffold(resizeToAvoidBottomInset: false, body: CatHomeBody(category : category));
  }
}
