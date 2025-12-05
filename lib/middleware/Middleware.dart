import 'package:examino/core/controller/auth/auth_controller.dart';
import 'package:examino/core/state/auth_state.dart';
import 'package:examino/routes/app_pages.dart';
import 'package:examino/routes/app_routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class Middleware extends GetMiddleware{

  final List<String> allowedRoutes;
  final String loginRoute;
  final String splashRoute;

  Middleware( {
    this.allowedRoutes = const [AppRoutes.LOGIN, AppRoutes.SIGNUP],
    this.loginRoute = '/login',
    this.splashRoute = '/signup',
    int? priority,
  }) {
    if (priority != null) this.priority = priority;
  }

  @override
  int? priority = 20;

  @override
  RouteSettings? redirect(String? route) {
    final auth = Get.find<AuthController>();
    final state = auth.state.value;

    if(allowedRoutes.contains(route)) return null;

    if(state is AuthLoading){
      return RouteSettings(name: AppRoutes.SPLASH);
    }

    if(state is AuthUnauthenticated){
      return RouteSettings(name: loginRoute);
    }

    if(state is AuthAuthenticated){
      return null;
    }

    return null;
  }
}