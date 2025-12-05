import 'package:examino/data/model/exam/question.dart';

class ExamQuestions {
  final Question question;
  final int marks;

  ExamQuestions({
    required this.question,
    required this.marks,
  });

  factory ExamQuestions.fromJson(Map<String, dynamic> json) {
    return ExamQuestions(
      question: Question.fromJson(json['question']),
      marks: json['marks'],
    );
  }
}
