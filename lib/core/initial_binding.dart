import 'package:examino/core/controller/auth/auth_controller.dart';
import 'package:examino/data/repository/auth/auth_repository.dart';
import 'package:examino/data/repository/exam/exam_repository.dart';
import 'package:examino/data/service/auth/auth_service.dart';
import 'package:examino/data/service/exam/exam_service.dart';
import 'package:examino/network/dio/api_client.dart';
import 'package:get/get.dart';
import 'package:examino/network/dio/dio_api.dart';
import 'package:examino/data/storage/storage_helper.dart';

import '../features/home/controller/HomeController.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {

    // DIO client everything depends on this
    Get.put<ApiClient>(ApiClient(baseUrl: 'https://dissentiently-hydrometric-damaris.ngrok-free.dev'),permanent: true);

    Get.put<StorageHelper>(StorageHelper(), permanent: true);

    // get post apis, depend on DioClient
    Get.lazyPut<DioApi>(() => DioApi(Get.find<ApiClient>()));

    //Auth Service depends on DaoApi
    Get.lazyPut<AuthService>(() => AuthService(Get.find<DioApi>()));

    // AuthRepository depends on AuthService
    Get.lazyPut<AuthRepository>(() => AuthRepository(Get.find<AuthService>(), Get.find<StorageHelper>()));

    Get.put<AuthController>(AuthController(Get.find<AuthRepository>()), permanent: true);

    // Exam------------
    Get.lazyPut<ExamService>(() => ExamService(Get.find<DioApi>()),fenix: true);
    Get.lazyPut<ExamRepository>(() => ExamRepository(Get.find<ExamService>()),fenix: true);
    //Get.lazyPut<HomeController>(() => HomeController(Get.find<ExamRepository>()));

  }

}