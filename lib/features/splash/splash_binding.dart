import 'package:examino/core/controller/auth/auth_controller.dart';
import 'package:examino/features/splash/splash_controller.dart';
import 'package:get/get.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController(Get.find<AuthController>()));
  }

}