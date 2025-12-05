import 'package:examino/core/controller/auth/auth_controller.dart';
import 'package:examino/data/repository/auth/auth_repository.dart';
import 'package:get/get.dart';

import '../controller/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController(
        repository: Get.find<AuthRepository>(),
        authController: Get.find<AuthController>(),
    ));
  }

}