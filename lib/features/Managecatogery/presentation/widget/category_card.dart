import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/constants.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Addcatogery/presentation/AddCatogeryview.dart';
import 'package:quizapp/features/ManageQuizes/presentation/manageQuizeview.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';

import 'confirm_delete_dialog.dart';

class CategoryCard extends StatelessWidget {
  final Catogorey catogery;
  final FirebaseFirestore database;
  const CategoryCard({
    super.key,
    required this.catogery,
    required this.database,
  });
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: SizeConfig.defaultSize! * 1),
      child: ListTile(
        contentPadding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
        leading: Container(
          padding: EdgeInsets.all(SizeConfig.defaultSize! * 0.5),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(Icons.category_outlined, size: 35),
        ),

        title: CustomText(title: catogery.name, style: Styles.textStyle8),
        subtitle: CustomText(
          title: catogery.description,
          style: Styles.textStyle1.copyWith(
            color: Kwhitecolor.withOpacity(0.8),
          ),
        ),
        trailing: PopupMenuButton(
          onSelected: (value) => _onSelect(context, value),
          itemBuilder: (ontext) => [
            _menuItem('edit', Icons.edit, context),
            _menuItem('delete', Icons.delete, context, color: Colors.redAccent),
          ],
        ),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ManageQuizeview(catogeryId: catogery.id),
          ),
        ),
      ),
    );
  }

  PopupMenuItem<String> _menuItem(
    String value,
    IconData icon,
    BuildContext context, {
    Color? color,
  }) {
    return PopupMenuItem(
      value: value,
      child: ListTile(
        leading: Icon(
          icon,
          color: color ?? Theme.of(context).primaryColor.withOpacity(0.6),
        ),
        title: CustomText(title: value.capitalize(), style: Styles.textStyle5),
        contentPadding: EdgeInsets.zero,
      ),
    );
  }

  Future<void> _onSelect(BuildContext context, String value) async {
    if (value == 'edit') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AddCatogeryView(catogery: catogery),
        ),
      );
    } else if (value == 'delete') {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (context) => ConfirmDeleteDialog(),
      );
      if (confirm == true) {
        await database.collection('catogeries').doc(catogery.id).delete();
      }
    }
  }
}

extension StringCap on String {
  String capitalize() =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
}
