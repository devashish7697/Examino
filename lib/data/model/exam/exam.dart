import 'exam_questions.dart';

class Exam {
  final int id;
  final String title;
  final String description;
  final List<ExamQuestions> questions;

  Exam({
    required this.id,
    required this.title,
    required this.description,
    required this.questions,
  });

  factory Exam.fromJson(Map<String, dynamic> json) {
    return Exam(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      questions: (json['questions'] as List)
          .map((q) => ExamQuestions.fromJson(q))
          .toList(),
    );
  }
}
