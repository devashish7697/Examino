import 'package:examino/data/model/exam/exam.dart';
import 'package:examino/network/api/api_response.dart';
import 'package:examino/network/dio/dio_api.dart';

class ExamService {
  final DioApi dioApi;

  ExamService(this.dioApi);

  Future<ApiResponse<List<dynamic>>> getAllExam() async {
    return await dioApi.get(
      path: '/api/exams',
    );
  }



}