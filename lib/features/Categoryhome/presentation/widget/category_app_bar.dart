import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';

class CategoryAppBar extends StatelessWidget {
  const CategoryAppBar({super.key, required this.category});
  final Catogorey category;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: SizeConfig.defaultSize! * 23,
      pinned: true,
      backgroundColor: Theme.of(context).primaryColor,
      elevation: 0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back, size: 30),
      ),
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: CustomText(
          title: category.description,
          style: Styles.textStyle1,
        ),
        background: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.category_rounded, size: 60, color: Colors.white),
              SizedBox(height: SizeConfig.defaultSize! * 1),
              CustomText(title: category.name, style: Styles.textStyle6),
              SizedBox(height: SizeConfig.defaultSize! * 3),
            ],
          ),
        ),
      ),
    );
  }
}
