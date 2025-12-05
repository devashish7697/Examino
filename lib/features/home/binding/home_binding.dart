import 'package:examino/core/controller/auth/auth_controller.dart';
import 'package:examino/data/repository/exam/exam_repository.dart';
import 'package:examino/features/home/controller/HomeController.dart';
import 'package:get/get.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    //Get.lazyPut<HomeController>(() => HomeController(Get.find<ExamRepository>()));
  }

}