import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';

class CatogeryService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collectionName = 'catogeries';

  Future<void> saveCategory(Catogorey catogery) async {
    await _firestore
        .collection(collectionName)
        .doc(catogery.id)
        .set(catogery.tomap());
  }

  Future<void> updateCategory(Catogorey catogery) async {
    await _firestore
        .collection(collectionName)
        .doc(catogery.id)
        .update(catogery.tomap());
  }

  String generateId() => _firestore.collection(collectionName).doc().id;
}
