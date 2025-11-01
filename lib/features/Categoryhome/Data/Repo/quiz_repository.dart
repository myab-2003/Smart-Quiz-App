import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';

class QuizRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Quiz>> fetchQuizzes(String categoryId) async {
    final snapshot = await _firestore
        .collection('quizzes')
        .where('catogeryId', isEqualTo: categoryId)
        .get();

    return snapshot.docs
        .map((doc) => Quiz.fromJson(doc.id, doc.data()))
        .toList();
  }
}
