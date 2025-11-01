import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';

class HomeRepository {
  final _firestore = FirebaseFirestore.instance;

  Future<List<Catogorey>> fetchCategories() async {
    final snapshot = await _firestore
        .collection('catogeries')
        .orderBy('name', descending: true)
        .get();

    return snapshot.docs
        .map((doc) => Catogorey.fromJson(doc.id, doc.data()))
        .toList();
  }
}
