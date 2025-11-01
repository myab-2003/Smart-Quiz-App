import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/widgets/Custom_button.dart';

class SaveCatogeryButton extends StatelessWidget {
  const SaveCatogeryButton({
    super.key,
    required this.isLoading,
    required this.isEditing,
    required this.onPressed,
  });

  final bool isLoading;
  final bool isEditing;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return MainCustombuttons(
      OnTap: isLoading ? () {} : onPressed,
      buttonname: isLoading
          ? 'Saving...'
          : isEditing
          ? 'Update Category'
          : 'Save Category',
    );
  }
}
