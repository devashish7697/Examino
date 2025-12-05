import 'package:examino/core/controller/auth/auth_controller.dart';
import 'package:examino/data/model/exam/exam.dart';
import 'package:examino/data/repository/exam/exam_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {

  final ExamRepository examRepository;
  HomeController(this.examRepository);

  final exams = <Exam>[].obs;
  final examFiltered = <Exam>[].obs;

  RxBool isLoading = false.obs;

  // search
  TextEditingController searchController = TextEditingController();
  final RxString searchText = ''.obs;

  @override
  void onInit() {
    getExams();

    // listens to typing changes
    searchController.addListener(() {
      searchText.value = searchController.text;
    });

    // listens after 400 milliseconds
    debounce(
      searchText,
        (_) => applySearch(),
      time: const Duration(milliseconds: 400),
    );

    super.onInit();
  }


  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  // return all exams list
  Future<void> getExams() async {
    isLoading.value = true;
    try {
      print('inside get exam in controller');
      final list = await examRepository.getExams();
      if(list.isEmpty) {
        throw Exception('list of exams is empty');
      }
      exams.value = list;
      examFiltered.assignAll(list);
    } catch (e) {
      print(e.toString());
      throw Exception('Exception occur at exam controller');
    } finally {
      isLoading.value = false;
    }
  }

  void applySearch() {
    final query = searchController.text.toLowerCase();
    if(query.isEmpty){
      examFiltered.assignAll(exams);
      return;
    }

    examFiltered.assignAll
      (
        exams.where(
          (exam) => exam.title.toLowerCase().contains(query) ||
          exam.description.toLowerCase().contains(query)
        ).toList(),
      );
  }



}