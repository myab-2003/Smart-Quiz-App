import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Categoryhome/presentation/cathomeviwe.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category, required this.index});
  final Catogorey category;
  final int index;
  @override
  Widget build(BuildContext context) {
    return Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Cathomeviwe(category: category),
                ),
              );
            },
            child: Container(
              padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.quiz,
                      size: 48,
                      color: Theme.of(context).primaryColor.withOpacity(0.8),
                    ),
                  ),
                  SizedBox(height: SizeConfig.defaultSize! * 1),
                  CustomText(title: category.name, style: Styles.textStyle8),
                  SizedBox(height: SizeConfig.defaultSize! * 1),
                  CustomText(
                    title: category.description,
                    style: Styles.textStyle1,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        )
        .animate(delay: Duration(milliseconds: 100 * index))
        .slideY(begin: 0.5, end: 0, duration: const Duration(milliseconds: 300))
        .fadeIn();
  }
}
