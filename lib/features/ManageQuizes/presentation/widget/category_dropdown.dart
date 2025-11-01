import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';

class CategoryDropdown extends StatelessWidget {
  final List<Catogorey> categories;
  final Catogorey? initialCategory;
  final String? selectedCategoryId;
  final ValueChanged<String?> onChanged;
  const CategoryDropdown({
    super.key,
    required this.categories,
    this.initialCategory,
    this.selectedCategoryId,
    required this.onChanged,
  });
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField2<String>(
      decoration: InputDecoration(
        labelText: 'Select Category',
        hintText: 'Select Category',
        prefixIcon: Icon(Icons.category, color: Theme.of(context).primaryColor),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Kgreycolor),
        ),
      ),
      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Theme.of(context).primaryColor.withOpacity(0.56),
        ),
      ),
      value: selectedCategoryId,
      items: [
        const DropdownMenuItem(
          value: null,
          child: CustomText(title: 'All Categories', style: Styles.textStyle1),
        ),
        ...categories.map(
          (c) => DropdownMenuItem(
            value: c.id,
            child: CustomText(title: c.name, style: Styles.textStyle3),
          ),
        ),
      ],
      onChanged: onChanged,
    );
  }
}
