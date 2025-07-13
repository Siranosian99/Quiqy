class QuizModel {
  String? type;
  String? difficulty;
  String? category;
  String? question;
  String? correctAnswer;
  List<String>? incorrectAnswers;

  QuizModel({this.type,
    this.difficulty,
    this.category,
    this.question,
    this.correctAnswer,
    this.incorrectAnswers});

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
        type: json['type'],
        difficulty: json['difficulty'],
        category: json['category'],
        question : json['question'],
        correctAnswer : json['correct_answer'],
        incorrectAnswers : json['incorrect_answers'].cast<String>());
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = type;
    data['difficulty'] = difficulty;
    data['category'] = category;
    data['question'] = question;
    data['correct_answer'] = correctAnswer;
    data['incorrect_answers'] = incorrectAnswers;
    return data;
  }

  @override
  String toString() {
    return 'Question: $question\nCorrect: $correctAnswer\nOptions: $incorrectAnswers';
  }
}




































