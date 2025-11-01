import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/Custom_button.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Addcatogery/presentation/AddCatogeryview.dart';


class EmptyState extends StatelessWidget {
  const EmptyState({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.category_outlined,
            color: Theme.of(context).primaryColor.withOpacity(0.6),
            size: 64,
          ),
          SizedBox(height: SizeConfig.defaultSize! * 2),
          CustomText(title: 'No Catogeries yet', style: Styles.textStyle4),
          SizedBox(height: SizeConfig.defaultSize! * 2),
          MainCustombuttons(
            buttonname: 'Add Catogery',
            OnTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddCatogeryView( )),
            ),
          ),
        ],
      ),
    );
  }
}
