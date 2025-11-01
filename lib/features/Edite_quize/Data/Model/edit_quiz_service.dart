import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';

class EditQuizService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> updateQuiz(Quiz quiz) async {
    await firestore
        .collection('quizzes')
        .doc(quiz.id)
        .update(quiz.toMap(isupdate: true)..remove('createdAt'));
  }
}
