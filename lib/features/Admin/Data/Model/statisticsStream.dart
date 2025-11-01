import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rxdart/rxdart.dart';

final FirebaseFirestore firestore = FirebaseFirestore.instance;

Stream<Map<String, dynamic>> statisticsStream() {
  final quizzesStream = firestore.collection('quizzes').snapshots();
  final categoriesStream = firestore.collection('catogeries').snapshots();

  return Rx.combineLatest2<QuerySnapshot, QuerySnapshot, Map<String, dynamic>>(
    quizzesStream,
    categoriesStream,
    (quizzesSnapshot, categoriesSnapshot) {
      final totalCategories = categoriesSnapshot.docs.length;
      final totalQuizzes = quizzesSnapshot.docs.length;

      final sortedQuizzes = List<DocumentSnapshot>.from(quizzesSnapshot.docs)
        ..sort((a, b) {
          DateTime getDate(DocumentSnapshot doc) {
            try {
              final data = doc.data() as Map<String, dynamic>?;
              if (data == null) return DateTime.fromMillisecondsSinceEpoch(0);
              final ts = data['createdAt'];
              if (ts is Timestamp) return ts.toDate();
              return DateTime.fromMillisecondsSinceEpoch(0);
            } catch (_) {
              return DateTime.fromMillisecondsSinceEpoch(0);
            }
          }

          return getDate(b).compareTo(getDate(a));
        });

      final lastQuizzes = sortedQuizzes.take(5).toList();

      final categoryData = categoriesSnapshot.docs.map((cat) {
        final catId = cat.id;
        final data = cat.data() as Map<String, dynamic>;
        final catName = data['name'] ?? 'Unnamed';
        final count = quizzesSnapshot.docs.where((quiz) {
          final qdata = quiz.data() as Map<String, dynamic>;
          return qdata['catogeryId'] == catId;
        }).length;

        return {'name': catName, 'count': count};
      }).toList();

      return {
        'totalCategories': totalCategories,
        'totalQuizzes': totalQuizzes,
        'catogeryData': categoryData,
        'lastQuizzes': lastQuizzes,
      };
    },
  );
}
