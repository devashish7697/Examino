import 'package:examino/data/model/exam/exam.dart';
import 'package:examino/data/service/exam/exam_service.dart';

class ExamRepository {

  final ExamService service;
  ExamRepository(this.service);

  Future<List<Exam>> getExams() async {

    try {
      final response = await service.getAllExam();
      if (!response.success || response.data == null) {
        throw Exception(response.message ?? "fetching all exams failed");
      }
      final json = response.data!;
      final exams = json.map((e) => Exam.fromJson(e)).toList();
      return exams;
    } catch (e) {
      print(e.toString());
      throw Exception('Error in getting exams/parsing model');
    }
  }

}