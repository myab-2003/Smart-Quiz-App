class Question {
  final String text;
  final List<String> options;
  final int correctoptiopn;

  Question({
    required this.text,
    required this.options,
    required this.correctoptiopn,
  });
  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      text: json['text']??'',
      options: List<String>.from(json['options']??[]),
      correctoptiopn: json['correctoptiopn']??0,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'options': options,
      'correctoptiopn': correctoptiopn,
    };
  }
  Question copyWith({
    String? text,
    List<String>? options,
    int? correctoptiopn,
  }) {
    return Question(
      text: text ?? this.text,
      options: options ?? this.options,
      correctoptiopn: correctoptiopn ?? this.correctoptiopn,
    );
  }
}
