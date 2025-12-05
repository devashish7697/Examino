import 'package:examino/data/model/user/user_model.dart';

class AuthState {
  AuthState();
}

class AuthInitial extends AuthState {
  AuthInitial();
}

class AuthLoading extends AuthState {
  AuthLoading();
}

class AuthAuthenticated extends AuthState {
  final UserModel user;
   AuthAuthenticated(this.user);
}

class AuthUnauthenticated extends AuthState {
   AuthUnauthenticated();
}

class AuthError extends AuthState {
  final String message;
   AuthError(this.message);
}

