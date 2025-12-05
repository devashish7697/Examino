import 'package:examino/features/bottom_nav/binding/nav_binding.dart';
import 'package:examino/features/bottom_nav/view/nav_screen.dart';
import 'package:examino/features/profile/binding/profile_binding.dart';
import 'package:examino/features/profile/view/profile_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

import '../features/auth/login/binding/login_binding.dart';
import '../features/auth/login/view/login_screen.dart';
import '../features/auth/signup/binding/signup_binding.dart';
import '../features/auth/signup/view/signup_screen.dart';
import '../features/home/binding/home_binding.dart';
import '../features/home/view/home_screen.dart';
import '../features/splash/splash_binding.dart';
import '../features/splash/splash_screen.dart';
import 'app_routes.dart';

class AppPages {

  static final routes = [

    GetPage(
      name: AppRoutes.LOGIN,
      page: () => LoginScreen(),
      binding: LoginBinding(),
    ),

    GetPage(
      name: AppRoutes.SPLASH,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: AppRoutes.SIGNUP,
      page: () => SignupScreen(),
      binding: SignupBinding(),
    ),


    GetPage(
      name: AppRoutes.HOME,
      page: () => HomeScreen(),
      binding: NavBinding(),
    ),

    GetPage(
      name: AppRoutes.PROFILE,
      page: () => ProfileScreen(),
      binding: NavBinding(),
    ),

    GetPage(
      name: AppRoutes.DASHBOARD,
      page: () => NavScreen(),
      binding: NavBinding(),
    ),

  ];
}