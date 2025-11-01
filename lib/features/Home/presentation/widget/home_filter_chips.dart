import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';

class HomeFilterChips extends StatelessWidget {
  const HomeFilterChips({
    super.key,
    required this.filters,
    required this.selectedFilter,
    required this.onFilterSelected,
  });
  final List<String> filters;
  final String selectedFilter;
  final ValueChanged<String> onFilterSelected;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Container(
        margin: EdgeInsets.all(SizeConfig.defaultSize! * 2),
        height: SizeConfig.defaultSize! * 6,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: filters.length,
          itemBuilder: (context, index) {
            final filter = filters[index];
            final isSelected = selectedFilter == filter;
            return Padding(
              padding: EdgeInsets.only(right: SizeConfig.defaultSize! * 2),
              child: ChoiceChip(
                label: CustomText(
                  title: filter,
                  style: Styles.textStyle8.copyWith(
                    color: isSelected ? Kwhitecolor : Kgreycolor,
                  ),
                ),
                selected: isSelected,
                selectedColor: Theme.of(context).primaryColor,
                backgroundColor: Kwhitecolor,
                onSelected: (context) => onFilterSelected(filter),
              ),
            );
          },
        ),
      ),
    );
  }
}
