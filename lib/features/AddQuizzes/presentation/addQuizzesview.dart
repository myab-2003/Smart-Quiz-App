import 'package:flutter/material.dart';
import 'package:quizapp/features/AddQuizzes/presentation/view/addQuizzzesbody.dart';
import 'package:quizapp/core/Utils/widgets/Cutstom_Appbar.dart';

class AddQuizzesview extends StatelessWidget {
  const AddQuizzesview({super.key, this.catogeryId , this.CatogeryName});
  final String? catogeryId;
  final  String ? CatogeryName;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppbar(text: CatogeryName != null ?  '${CatogeryName}' : 'Add Quizzes' , ),
      body: AddQuizzesBody(categoryId: catogeryId , CatogeryName: CatogeryName,),
    ); 
  }
}
