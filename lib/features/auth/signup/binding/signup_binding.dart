import 'package:examino/data/repository/auth/auth_repository.dart';
import 'package:examino/features/auth/signup/controller/signup_controller.dart';
import 'package:get/get.dart';

class SignupBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<SignupController>(() => SignupController(Get.find<AuthRepository>()));
  }

}