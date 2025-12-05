import 'dart:io';

import 'package:examino/core/controller/auth/auth_controller.dart';
import 'package:examino/data/model/user/user_model.dart';
import 'package:examino/data/storage/storage_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';


class ProfileController extends GetxController {

  final StorageHelper helper;
  final AuthController authController;
  final ImagePicker imagePicker = ImagePicker();

  var user = Rxn<UserModel>();
  RxBool isLoading = false.obs;

  // profile
  Rx<File?> profile = Rxn<File?>(null);

  ProfileController(this.helper, this.authController);

  @override
  void onInit() {
    loadUser();
    loadProfile();
    super.onInit();
  }

  void loadUser() async {
    user.value = await helper.readUser();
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

  // profile pickers methods

  Future<void> pickFromGallery() async {
    try {
      final image = await imagePicker.pickImage(source: ImageSource.gallery);
      if(image != null) {
        final file = File(image.path);
        await saveProfile(file);
        profile.value = file;
        Get.snackbar("Profile uploaded Succesfully", "Your profile photo has been set",
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.white,
          backgroundColor: Colors.green.shade400,
        );
      }
    } catch (e) {
      print('Unsuccessfull to pick image');
      Get.snackbar("Failed", "Your profile photo uploading is unsuccessful",
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.white,
        backgroundColor: Colors.red.shade600,
      );
    }
  }

  Future<void> pickFromCamera() async {
    try {
      final image = await imagePicker.pickImage(source: ImageSource.camera);
      if(image != null) {
        final file = File(image.path);
        await saveProfile(file);
        profile.value = File(image.path);
        Get.snackbar("Profile uploaded Succesfully", "Your profile photo has been set",
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.white,
          backgroundColor: Colors.green.shade400,
        );
      }
    } catch (e) {
      print('Unsuccessfull to pick image');
      Get.snackbar("Failed", "Your profile photo uploading is unsuccessful",
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.white,
        backgroundColor: Colors.red.shade600,
      );
    }

  }

  Future<void> saveProfile(File file) async {
    isLoading.value = true;
    try {
      final appDir = await getApplicationDocumentsDirectory();
      final ext = file.path.split('.').last; // profile format .png, .jpeg, ,jpg like any

      // Remove old DP
      final oldPath = await helper.readDp();
      if (oldPath != null) {
        final oldFile = File(oldPath);
        if (await oldFile.exists()) oldFile.delete();
      }

      final newPath = "${appDir.path}/profile_dp.${ext}";
      final image = await file.copy(newPath);

      profile.value = image;
      await helper.writeDp(newPath);
    } catch (e) {
      print('Exeption in saving profile');
    } finally {
      isLoading.value = false;
    }

  }

  Future<void> loadProfile() async {
    isLoading.value = true;
    try {
      final path = await helper.readDp();
      if(path != null && File(path).existsSync()) {
        profile.value = File(path);
      }
    } catch (e) {
      print('Failed to load profile');
      Get.snackbar("Failed", "Failed to load profile",
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.white,
        backgroundColor: Colors.red.shade600,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteProfile() async {
    try{
      final currentPath = await helper.readDp();
      await helper.deleteDp();

      if(currentPath != null) {
        final file = File(currentPath);
        if(await file.exists()){
          await file.delete();
        }
      }
      profile.value = null;
      Get.snackbar("Profile Removed", "Your profile photo has been removed",
          snackPosition: SnackPosition.BOTTOM,
          colorText: Colors.white,
          backgroundColor: Colors.green.shade400,
      );
    } catch (e) {
      print('Unsuccessfull to delete image');
      Get.snackbar("Failed", "Your profile photo removing is unsuccessful",
        snackPosition: SnackPosition.BOTTOM,
        colorText: Colors.white,
        backgroundColor: Colors.red.shade600,
      );
    }
  }

}