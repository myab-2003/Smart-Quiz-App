import 'package:quizapp/features/Home/Data/Model/question.dart';

class Quiz {
  final String id;
  final String title;
  final String catogeryId;
  final int timelimit;
  final List<Question> questions;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Quiz({
    required this.id,
    required this.title,
    required this.catogeryId,
    required this.timelimit,
    required this.questions,
    this.createdAt,
    this.updatedAt,
  });
  factory Quiz.fromJson(String id, Map<String, dynamic> json) {
    return Quiz(
      id: id,
      title: json['title'] ?? '',
      catogeryId: json['catogeryId'],
      timelimit: json['timelimit'] ?? 0,
      questions: ((json['questions'] ?? []) as List)
          .map((e) => Question.fromJson(e))
          .toList(),
      createdAt: json['createdAt']?.toDate(),
      updatedAt: json['updatedAt']?.toDate(),
    );
  }
  Map<String, dynamic> toMap({bool isupdate = false}) {
    return {
      'title': title,
      'catogeryId': catogeryId,
      'timelimit': timelimit,
      'questions': questions.map((e) => e.toJson()).toList(),
      if (isupdate) 'updatedAt': DateTime.now(),
      'createAt': createdAt,
    };
  }

  Quiz copyWith({
    String? title,
    String? catogeryid,
    int? timelimit,
    List<Question>? questions,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Quiz(
      id: id,
      title: title ?? this.title,
      catogeryId: catogeryid ?? this.catogeryId,
      timelimit: timelimit ?? this.timelimit,
      questions: questions ?? this.questions,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }
}
