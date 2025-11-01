import 'package:flutter/material.dart';

import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/widgets/custom_text_form_field.dart';

class CatogeryFormFields extends StatelessWidget {
  const CatogeryFormFields({
    super.key,
    required this.nameController,
    required this.descriptionController,
  });

  final TextEditingController nameController;
  final TextEditingController descriptionController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextFormField(
          controller: nameController,
          labelText: 'Category Name',
          hintText: 'Enter category name',
          prefixIcon: Icons.category,
          validator: (value) => value!.isEmpty ? 'Enter category name' : null,
        ),
        SizedBox(height: SizeConfig.defaultSize! * 3),
        CustomTextFormField(
          controller: descriptionController,
          labelText: 'Description',
          hintText: 'Enter category description',
          prefixIcon: Icons.description,
          validator: (value) =>
              value!.isEmpty ? 'Enter category description' : null,
          maxLines: 3,
        ),
      ],
    );
  }
}
