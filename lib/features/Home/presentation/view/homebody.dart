import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quizapp/features/Home/Data/controller/home_controller.dart';
import 'package:quizapp/features/Home/presentation/widget/home_app_bar.dart';
import 'package:quizapp/features/Home/presentation/widget/home_categories_grid.dart';
import 'package:quizapp/features/Home/presentation/widget/home_filter_chips.dart';

class HomeBody extends StatefulWidget {
  const HomeBody({super.key});
  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  late TextEditingController searchController;
  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeController()..loadCategories(),
      builder: (context, index) {
        final controller = context.watch<HomeController>();
        return CustomScrollView(
          slivers: [
            HomeAppBar(
              searchController: searchController,
              selectedFilter: controller.selectedFilter,
              onSearchChanged: (value) => controller.filterCategories(
                value,
                categoryFilter: controller.selectedFilter,
              ),
              onClearSearch: () {
                searchController.clear();
                controller.filterCategories('');
                setState(() {});
              },
            ),
            HomeFilterChips(
              filters: controller.categoryFilters,
              selectedFilter: controller.selectedFilter,
              onFilterSelected: controller.setFilter,
            ),
            HomeCategoriesGrid(
              categories: controller.filteredCategories,
              isLoading: controller.isLoading,
            ),
          ],
        );
      },
    );
  }
}
