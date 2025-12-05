import 'package:examino/core/controller/auth/auth_controller.dart';
import 'package:get/get.dart';

class NavController extends GetxController {

  final AuthController authController;
  RxBool isLoading = false.obs;
  RxInt currentIndex = 0.obs;

  NavController(this.authController);

  void changeTab(int value){
    currentIndex.value = value;
  }

  Future<void> logout() async {
    isLoading.value = true;
    try {
      await authController.logout();
    } catch (e) {
      throw Exception(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

}