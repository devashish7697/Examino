import 'package:dio/dio.dart';
import 'package:examino/core/utils/storage_keys.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthInterceptor extends Interceptor {

  final FlutterSecureStorage secureStorage;
  AuthInterceptor(this.secureStorage);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {

    try{
      final token = await secureStorage.read(key: StorageKeys.accessToken);
      print("ATTACHED TOKEN: $token");

        if (token != null && token.trim().isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
          print("ATTACHED TOKEN: $token");
        }
      return handler.next(options);
    } catch (e) {
      throw Exception('Error getting token from Secure Storage');
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // if server returns 401 error or token invalid or expired
    if(err.response?.statusCode == 401){
      // on error remove user and token from Storage
      await secureStorage.delete(key: StorageKeys.accessToken);
      await secureStorage.delete(key: StorageKeys.user);
    }

    return handler.next(err);

  }

}