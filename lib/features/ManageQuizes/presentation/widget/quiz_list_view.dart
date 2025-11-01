import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/Custom_button.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/AddQuizzes/presentation/addQuizzesview.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';
import 'quiz_card.dart';
class QuizListView extends StatelessWidget {
  final Stream<QuerySnapshot> stream;
  final String searchQuery;
  final FirebaseFirestore firestore;
  final String? catogeryId;
  final Catogorey? Catogery;
  const QuizListView({
    super.key,
    required this.stream,
    required this.searchQuery,
    required this.firestore,
    this.catogeryId,
    this.Catogery,
  });
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(
            child: CustomText(title: 'Error', style: Styles.textStyle6),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final quizzes = snapshot.data!.docs
            .map(
              (doc) =>
                  Quiz.fromJson(doc.id, doc.data() as Map<String, dynamic>),
            )
            .where(
              (quiz) =>
                  searchQuery.isEmpty ||
                  quiz.title.toLowerCase().contains(searchQuery),
            )
            .toList();
        if (quizzes.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.quiz,
                  size: SizeConfig.defaultSize! * 8,
                  color: Theme.of(context).primaryColor.withOpacity(0.5),
                ),
                SizedBox(height: SizeConfig.defaultSize! * 2),
                const CustomText(
                  title: 'No Quizzes yet',
                  style: Styles.textStyle4,
                ),
                SizedBox(height: SizeConfig.defaultSize! * 2),
                MainCustombuttons(
                  buttonname: 'Create Quiz',
                  OnTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddQuizzesview(
                          catogeryId: catogeryId,
                          CatogeryName: Catogery?.name,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: quizzes.length,
          itemBuilder: (context, index) =>
              QuizCard(quiz: quizzes[index], firestore: firestore),
        );
      },
    );
  }
}
