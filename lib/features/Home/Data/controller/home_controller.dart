import 'package:flutter/material.dart';
import 'package:quizapp/features/Home/Data/Repo/home_repository.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';
class HomeController extends ChangeNotifier {
  final HomeRepository _repository = HomeRepository();

  List<Catogorey> allCategories = [];
  List<Catogorey> filteredCategories = [];
  List<String> categoryFilters = ['All'];
  String selectedFilter = 'All';
  bool isLoading = true;
  Future<void> loadCategories() async {
    isLoading = true;
    notifyListeners();

    allCategories = await _repository.fetchCategories();

    categoryFilters =
        ['All'] +
        allCategories.map((category) => category.name).toSet().toList();

    filteredCategories = allCategories;
    isLoading = false;

    notifyListeners();
  }
  void filterCategories(String query, {String? categoryFilter}) {
    filteredCategories = allCategories.where((category) {
      final matchesSearch =
          category.name.toLowerCase().contains(query.toLowerCase()) ||
          category.description.toLowerCase().contains(query.toLowerCase());

      final matchesCategory =
          categoryFilter == null ||
          categoryFilter == 'All' ||
          category.name.toLowerCase() == categoryFilter.toLowerCase();

      return matchesSearch && matchesCategory;
    }).toList();

    notifyListeners();
  }
  void setFilter(String filter) {
    selectedFilter = filter;
    filterCategories('', categoryFilter: filter);
  }
}
