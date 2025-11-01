import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/size_confige.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/Snackbar.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Edite_quize/presentation/editequizeview.dart';
import 'package:quizapp/features/ManageQuizes/Data/Model/quiz.dart';
class QuizCard extends StatelessWidget {
  final Quiz quiz;
  final FirebaseFirestore firestore;
  const QuizCard({super.key, required this.quiz, required this.firestore});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.defaultSize! * 1,
        vertical: SizeConfig.defaultSize! * 1,
      ),
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: ListTile(
          leading: Container(
            padding: EdgeInsets.all(SizeConfig.defaultSize! * 1),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.quiz_rounded),
          ),
          title: CustomText(title: quiz.title, style: Styles.textStyle1),
          subtitle: Row(
            children: [
              const Icon(Icons.question_answer, size: 16),
              SizedBox(width: SizeConfig.defaultSize! * 0.5),
              CustomText(
                title: '${quiz.questions.length} Questions',
                style: Styles.textStyle3,
              ),
              SizedBox(width: SizeConfig.defaultSize! * 2.5),
              const Icon(Icons.timer_outlined, size: 16),
              SizedBox(width: SizeConfig.defaultSize! * 0.5),
              CustomText(
                title: '${quiz.timelimit} Mins',
                style: Styles.textStyle5,
              ),
            ],
          ),
          trailing: PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'edit',
                child: ListTile(
                  leading: const Icon(Icons.edit),
                  title: const CustomText(
                    title: 'Edit',
                    style: Styles.textStyle5,
                  ),
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: ListTile(
                  leading: const Icon(Icons.delete, color: Colors.redAccent),
                  title: const CustomText(
                    title: 'Delete',
                    style: Styles.textStyle5,
                  ),
                ),
              ),
            ],
            onSelected: (value) async {
              if (value == 'delete') {
                await firestore.collection('quizzes').doc(quiz.id).delete();
                if (!context.mounted) return;
                showCustomSnackBar(
                  context,
                  message: 'Quiz deleted successfully',
                  backgroundColor: Colors.redAccent,
                );
              }
              if (value == 'edit') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>  EditeQuizeView( quiz: quiz),
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
