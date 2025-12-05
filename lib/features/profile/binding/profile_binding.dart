import 'package:examino/core/controller/auth/auth_controller.dart';
import 'package:examino/data/storage/storage_helper.dart';
import 'package:examino/features/profile/controller/ProfileController.dart';
import 'package:get/get.dart';

class ProfileBinding extends Bindings {

  @override
  void dependencies() {
    //Get.lazyPut<ProfileController>(() => ProfileController(Get.find<StorageHelper>(), Get.find<AuthController>()));
  }

}