import 'dart:io';

import 'package:dio/dio.dart';
import 'package:examino/network/dio/auth_interceptor.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ApiClient {

  final Dio _dio;
  ApiClient._internal(this._dio,){
    print('________APICLIENT CREATED __________');
  }

  factory ApiClient({required String baseUrl}){
    final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
    Dio dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      receiveTimeout: Duration(seconds: 15),
      sendTimeout: Duration(seconds: 15),
      responseType: ResponseType.json,
      contentType: 'application/json',
      followRedirects: true,
      validateStatus: (status) => status != null && status < 500,
    ));
    
    dio.interceptors.add(AuthInterceptor(secureStorage));
    dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
    return ApiClient._internal(dio);
  }

  Dio get client => _dio;
}