import 'package:flutter/material.dart';
import 'package:quizapp/features/Addcatogery/presentation/AddCatogeryview.dart';
import 'package:quizapp/features/Managecatogery/presentation/View/managecatogeriesbody.dart';
import 'package:quizapp/core/Utils/widgets/Cutstom_Appbar.dart';

class Managecatogeryview extends StatelessWidget {
  const Managecatogeryview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppbar(
        text: 'Manage Category',
        OnTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddCatogeryView() ),
            
          );
        },
        iconData: Icons.add_circle_outline,
      ),
      body: Managecatogeriesbody(),
    );
  }
}
