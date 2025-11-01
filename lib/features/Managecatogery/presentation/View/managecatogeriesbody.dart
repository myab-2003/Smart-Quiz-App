import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:quizapp/core/Utils/widgets/custom_loading_indicator.dart';
import 'package:quizapp/core/Utils/styles.dart';
import 'package:quizapp/core/Utils/widgets/text.dart';
import 'package:quizapp/features/Managecatogery/Data/Model/category.dart';
import 'package:quizapp/features/Managecatogery/presentation/widget/category_card.dart';
import 'package:quizapp/features/Managecatogery/presentation/widget/empty_state.dart';
class Managecatogeriesbody extends StatelessWidget {
  Managecatogeriesbody({super.key});
  final _db = FirebaseFirestore.instance;
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      stream: _db.collection('catogeries').orderBy('name').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: CustomText(title: 'Error', style: Styles.textStyle6),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CustomLoadingIndicator());
        }

        final catogeries = snapshot.data!.docs
            .map(
              (doc) => Catogorey.fromJson(
                doc.id,
                doc.data() as Map<String, dynamic>,
              ),
            )
            .toList();

        if (catogeries.isEmpty) return EmptyState();

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: catogeries.length,
          itemBuilder: (context, i) =>
              CategoryCard(catogery: catogeries[i], database: _db),
        );
      },
    );
  }
}
