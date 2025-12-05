class Question {
  final int id;
  final String text;
  final String subject;
  final String optionA;
  final String optionB;
  final String optionC;
  final String optionD;

  Question({
    required this.id,
    required this.text,
    required this.subject,
    required this.optionA,
    required this.optionB,
    required this.optionC,
    required this.optionD,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      text: json['text'],
      subject: json['subject'],
      optionA: json['optionA'],
      optionB: json['optionB'],
      optionC: json['optionC'],
      optionD: json['optionD'],
    );
  }
}
