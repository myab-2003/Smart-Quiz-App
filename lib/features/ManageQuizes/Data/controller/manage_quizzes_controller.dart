import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';

class ManageQuizzesController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  /// تحميل الفئات من Firestore
  Future<Map<String, dynamic>> fetchCategories(String? categoryId) async {
    try {
      final snapshot = await firestore.collection('catogeries').get();
      final categories = snapshot.docs
          .map((doc) => Catogorey.fromJson(doc.id, doc.data()))
          .toList();

      Catogorey? initialCategory;
      String? selectedCategoryId;

      if (categoryId != null) {
        initialCategory = categories.firstWhere(
          (c) => c.id == categoryId,
          orElse: () =>
              Catogorey(id: categoryId, name: 'Unknown', description: ''),
        );
        selectedCategoryId = initialCategory.id;
      }

      return {
        'categories': categories,
        'initialCategory': initialCategory,
        'selectedCategoryId': selectedCategoryId,
      };
    } catch (e) {
      print('Error fetching categories: $e');
      return {
        'categories': [],
        'initialCategory': null,
        'selectedCategoryId': null,
      };
    }
  }

  /// جلب Stream للكويزات
  Stream<QuerySnapshot> getQuizzesStream(String? categoryId) {
    Query query = firestore.collection('quizzes');
    if (categoryId != null) {
      query = query.where('catogeryId', isEqualTo: categoryId);
    }
    return query.snapshots();
  }
}
