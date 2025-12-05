import 'package:examino/core/controller/auth/auth_controller.dart';
import 'package:examino/data/repository/exam/exam_repository.dart';
import 'package:examino/data/storage/storage_helper.dart';
import 'package:examino/features/bottom_nav/controller/nav_controller.dart';
import 'package:examino/features/home/controller/HomeController.dart';
import 'package:examino/features/profile/controller/ProfileController.dart';
import 'package:get/get.dart';

class NavBinding extends Bindings {

  @override
  void dependencies() {
    Get.lazyPut<NavController>(() => NavController(Get.find<AuthController>()));
    Get.lazyPut<HomeController>(() => HomeController(Get.find<ExamRepository>()));
    Get.lazyPut<ProfileController>(() => ProfileController(Get.find<StorageHelper>(), Get.find<AuthController>()));
  }

}