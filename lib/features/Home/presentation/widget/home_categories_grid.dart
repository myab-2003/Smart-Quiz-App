import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/widgets/custom_loading_indicator.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';
import 'package:quizapp/features/Home/presentation/widget/category_card.dart';

class HomeCategoriesGrid extends StatelessWidget {
  final List<Catogorey> categories;
  final bool isLoading;
  const HomeCategoriesGrid({
    super.key,
    required this.categories,
    this.isLoading = false,
  });
  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return SliverToBoxAdapter(
        child: CustomLoadingIndicator(num: SizeConfig.defaultSize! * 15),
      );
    }
    return SliverPadding(
      padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (context, index) =>
              CategoryCard(category: categories[index], index: index),
          childCount: categories.length,
        ),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: SizeConfig.defaultSize! * 2,
          mainAxisSpacing: SizeConfig.defaultSize! * 2,
          childAspectRatio: 0.8,
        ),
      ),
    );
  }
}
