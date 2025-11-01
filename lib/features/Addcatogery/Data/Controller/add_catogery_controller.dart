import 'package:flutter/material.dart';
import 'package:quizapp/features/Addcatogery/Data/Service/category_service.dart';
import 'package:quizapp/features/Addcatogery/presentation/widget/discard_dialog.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';

class AddCatogeryController {
  final CatogeryService _service = CatogeryService();
  Future<void> saveCatogery({
    required BuildContext context,
    required GlobalKey<FormState> formKey,
    required TextEditingController nameController,
    required TextEditingController descriptionController,
    Catogorey? catogery,
    required VoidCallback onLoading,
    required VoidCallback onFinish,
  }) async {
    if (!formKey.currentState!.validate()) return;
    onLoading();
    try {
      if (catogery != null) {
        // تحديث
        final updated = catogery.copyWith(
          name: nameController.text.trim(),
          description: descriptionController.text.trim(),
        );
        await _service.updateCategory(updated);
        _showSnack(context, 'Category updated successfully');
      } else {
        // حفظ جديد
        final newCatogery = Catogorey(
          id: _service.generateId(),
          name: nameController.text.trim(),
          description: descriptionController.text.trim(),
          createAt: DateTime.now(),
        );
        await _service.saveCategory(newCatogery);
        _showSnack(context, 'Category saved successfully');
      }

      Navigator.of(context).pop();
    } catch (e) {
      debugPrint('Error saving category: $e');
      _showSnack(context, 'An error occurred. Please try again.');
    } finally {
      onFinish();
    }
  }

  /// دالة التأكيد عند الرجوع
  Future<bool> onWillPop(
    BuildContext context,
    TextEditingController nameController,
    TextEditingController descriptionController,
  ) async {
    if (nameController.text.isNotEmpty ||
        descriptionController.text.isNotEmpty) {
      return await showDiscardDialog(context);
    }
    return true;
  }

  void _showSnack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
