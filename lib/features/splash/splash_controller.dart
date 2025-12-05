import 'package:get/get.dart';

import '../../core/controller/auth/auth_controller.dart';
import '../../core/state/auth_state.dart';
import '../../routes/app_routes.dart';

class SplashController extends GetxController {

  final AuthController authController;

  SplashController(this.authController);

  @override
  void onInit() {
    super.onInit();
    startApp();
  }

  Future<void> startApp() async {
    print("------ SPLASH START ------");

    await Future.delayed(const Duration(seconds: 3));

    print("Splash: Calling autoLogin()");
    await authController.autoLogin();

    print("Splash: State = ${authController.state.value}");

    if (authController.state.value is AuthAuthenticated) {
      print("Splash: Redirect → HOME");
      Get.offAllNamed(AppRoutes.DASHBOARD);
    } else {
      print("Splash: Redirect → LOGIN");
      Get.offAllNamed(AppRoutes.LOGIN);
    }
  }
}