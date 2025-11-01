import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';

class QuizCategoryDropdown extends StatelessWidget {
  final String? selectedCategoryId;
  final Function(String?) onCategoryChanged;

  const QuizCategoryDropdown({
    super.key,
    required this.selectedCategoryId,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    final firestore = FirebaseFirestore.instance;
    return StreamBuilder<QuerySnapshot>(
      stream: firestore.collection('catogeries').orderBy('name').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const CircularProgressIndicator();

        final categories = snapshot.data!.docs
            .map(
              (doc) => Catogorey.fromJson(
                doc.id,
                doc.data() as Map<String, dynamic>,
              ),
            )
            .toList();

        return DropdownButtonFormField2<String>(
          decoration: InputDecoration(
            labelText: 'Select Category',
            prefixIcon: Icon(
              Icons.category,
              color: Theme.of(context).primaryColor,
            ),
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
          items: categories
              .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
              .toList(),
          onChanged: onCategoryChanged,
        );
      },
    );
  }
}
