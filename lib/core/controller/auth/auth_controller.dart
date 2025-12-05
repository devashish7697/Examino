import 'package:examino/core/state/auth_state.dart';
import 'package:examino/data/model/user/user_model.dart';
import 'package:examino/data/repository/auth/auth_repository.dart';
import 'package:examino/routes/app_pages.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';

class AuthController extends GetxController {

  final AuthRepository authRepository;

  AuthController(this.authRepository){
    print('________AUTH CONTROLLER CREATED __________');
  }

  // Global Auth states
  final Rx<AuthState> state =  Rx<AuthState>(AuthInitial());

  // ----------------- AUTO LOGIN ---------------------------------------
  Future<void> autoLogin() async {
    print("AUTH: Starting auto-login...");
    state.value = AuthLoading();

    try {
      final user = await authRepository.autoLogin();
      if(user != null){
        print("AuthController: autoLogin() -> Authenticated");
        state.value = AuthAuthenticated(user);
      } else {
        print("AuthController: autoLogin() -> Unauthenticated");
        state.value =  AuthUnauthenticated();
      }
    } catch (e){
      print("AuthController: autoLogin() -> ERROR $e");
      state.value = AuthUnauthenticated();
    }
  }

  // set Authenticated after user login
  void setUserAuthenticated(UserModel user) {
    state.value = AuthAuthenticated(user);
  }

  //---------------- LOGOUT -------------------------------------
  Future<void> logout() async {

    try {
      await authRepository.logout();
      state.value = AuthUnauthenticated();

      // on logout navigate to login
      if(Get.currentRoute != AppRoutes.LOGIN){
        Get.offAllNamed(AppRoutes.LOGIN);
      }
    } catch (e){
      state.value = AuthUnauthenticated();
      throw Exception('Unknown Eception occured at logout ${e}');
    }

  }


  // HELPERS
  bool get isAuthenticated => state.value is AuthAuthenticated;

  UserModel? get getCurrentUser => state.value is AuthAuthenticated ? (state.value as AuthAuthenticated).user : null;

  bool hasRole(String role){
    if(getCurrentUser == null) return false;
    return getCurrentUser!.roles.contains(role);
  }

  bool get isAdmin => hasRole("ROLE_ADMIN");
  bool get isUser => hasRole("ROLE_USER");

}