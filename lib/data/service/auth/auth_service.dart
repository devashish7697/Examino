import 'package:examino/network/api/api_response.dart';
import 'package:examino/network/dio/dio_api.dart';

class AuthService {

  final DioApi dioApi;
  AuthService(this.dioApi){
    print('________AUTH SERVICE CREATED __________');
  }

  Future<ApiResponse<Map<String,dynamic>>> login({
    required String usernameOrEmail, required String password}) async
  {
    return await dioApi.post(
        path: '/api/auth/login',
      data: {
          'usernameOrEmail' : usernameOrEmail,
        'password' : password,
      }
    );
  }

  Future<ApiResponse<Map<String,dynamic>>> signup(Map<String,dynamic> payload) async
  {
    return await dioApi.post(
        path: '/api/auth/signup',
        data: payload,
    );
  }

  Future<ApiResponse<Map<String,dynamic>>> getUser(int id) async
  {
    return await dioApi.get(
      path: '/api/users/get/${id}',
    );
  }

}