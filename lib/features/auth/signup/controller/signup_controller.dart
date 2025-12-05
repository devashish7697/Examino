import 'package:examino/data/repository/auth/auth_repository.dart';
import 'package:examino/routes/app_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {

  final AuthRepository repository;
  SignupController(this.repository);

  //form key
  final formKey = GlobalKey<FormState>();

  // Text input fields
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();



  RxBool isLoading = false.obs;

  Future<void> signup() async {
    isLoading.value = true;

    try {
      final user = await repository.signUp(
          username: usernameController.text,
          password: passwordController.text,
          name: nameController.text,
          email: emailController.text
      );
      if(user != null){
        Get.toNamed(AppRoutes.LOGIN);
        Get.snackbar(
        'Signup Successfully',
        'Login to Continue your journey.',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 4),
        backgroundColor: CupertinoColors.white,
          barBlur: 2,
          colorText: Colors.black,
        );
        Get.snackbar(
          'Signup failed',
          'User is null',
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 4),
          backgroundColor: CupertinoColors.white,
          barBlur: 2,
          colorText: Colors.black,
        );
      }

    } catch (e) {
      Get.snackbar(
        '',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
        backgroundColor: CupertinoColors.white,
        barBlur: 2,
        colorText: Colors.black,
      );
      print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    const pattern =
        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
    final regex = RegExp(pattern);

    if (!regex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }

    return null;
  }

  String? usernameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Username is required';
    }

    if (value.contains(' ')) {
      return 'Username cannot contain spaces';
    }

    if (value.length < 3) {
      return 'Username must be at least 3 characters';
    }

    return null;
  }

  String? nameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }

    final regex = RegExp(r'^[a-zA-Z ]+$');
    if (!regex.hasMatch(value.trim())) {
      return 'Name can contain only letters';
    }

    return null;
  }

  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }


}