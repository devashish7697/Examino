import 'dart:ffi';

import 'package:examino/core/controller/auth/auth_controller.dart';
import 'package:examino/core/state/auth_state.dart';
import 'package:examino/data/repository/auth/auth_repository.dart';
import 'package:examino/routes/app_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {

  final AuthRepository repository;
  final AuthController authController;

  LoginController({
    required this.repository,
    required this.authController
  });

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  RxBool isLoading = false.obs;


  // login method
  Future<void> login() async {
    isLoading.value = true;

    try {
      final user = await repository.login(
          usernameOrEmail: usernameController.text,
          password: passwordController.text,
      );
      authController.setUserAuthenticated(user);
      Get.offAllNamed(AppRoutes.DASHBOARD);

    } catch (e) {
      Get.snackbar('Login Failed', e.toString(),
        snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }

}