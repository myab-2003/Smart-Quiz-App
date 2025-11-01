import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/widgets/search_field.dart';
import 'package:quizapp/features/Home/presentation/widget/Discription.dart';
import 'package:quizapp/features/Home/presentation/widget/titlewidget.dart';
import 'package:quizapp/features/Home/presentation/widget/welcomewidget.dart';
class HomeAppBar extends StatelessWidget {
  const HomeAppBar({
    super.key,
    required this.searchController,
    required this.selectedFilter,
    required this.onSearchChanged,
    required this.onClearSearch,
  });
  final TextEditingController searchController;
  final String selectedFilter;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: SizeConfig.defaultSize! * 30,
      pinned: true,
      floating: true,
      centerTitle: true,
      backgroundColor: Theme.of(context).primaryColor,
      elevation: 0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      title: Titlewidget(),
      flexibleSpace: FlexibleSpaceBar(
        background: SafeArea(
          child: Column(
            children: [
              SizedBox(height: kToolbarHeight + SizeConfig.defaultSize! * 1),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.defaultSize! * 2,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: SizeConfig.defaultSize! * 2.25),
                    welcomewidget(),
                    SizedBox(height: SizeConfig.defaultSize! * 1),
                    Discription(),
                    SizedBox(height: SizeConfig.defaultSize! * 2),
                    SearchTextfeild(
                      controller: searchController,
                      hint: 'Search Categories...',
                      prefixIcon: IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.search,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      suffixIcon: searchController.text.isNotEmpty
                          ? IconButton(
                              onPressed: onClearSearch,
                              icon: Icon(
                                Icons.clear,
                                color: Theme.of(context).primaryColor,
                              ),
                            )
                          : null,
                      onChanged: onSearchChanged,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
