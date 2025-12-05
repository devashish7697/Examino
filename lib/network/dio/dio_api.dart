import 'package:dio/dio.dart';
import 'package:examino/network/api/api_response.dart';
import 'package:examino/network/dio/api_client.dart';

class DioApi {

  final ApiClient apiClient;
  DioApi(this.apiClient){
    print('________DIOAPI CREATED __________');
  }

  //post request
  Future<ApiResponse<T>> post<T>({
    required String path,
    Map<String,dynamic>? queryParameter,
    dynamic data,
    Options? options
  }) async {

    try {
      final response = await apiClient.client.post(
        path,
        data: data,
        queryParameters: queryParameter,
        options: options,
      );
      return handleResponse<T>(response);
    } on DioException catch (e){
      return _handleDioError<T>(e);
    }catch (e){
      return ApiResponse.error('Unexpected Error ${e}');
    }

  }

  // get request
  Future<ApiResponse<T>> get<T>({
    required String path,
    Map<String,dynamic>? queryParameter,
    Options? options
  }) async {

    try {
      final response = await apiClient.client.get(
        path,
        queryParameters: queryParameter,
        options: options,
      );
      return handleResponse<T>(response);
    } on DioException catch (e){
      return _handleDioError<T>(e);
    }catch (e){
      return ApiResponse.error('Unexpected Error ${e}');
    }

  }

  // put request
  Future<ApiResponse<T>> put<T>({
    required String path,
    Map<String,dynamic>? queryParameter,
    dynamic data,
    Options? options
  }) async {

    try {
      final response = await apiClient.client.put(
        path,
        queryParameters: queryParameter,
        data: data,
        options: options,
      );
      return handleResponse<T>(response);
    } on DioException catch (e){
      return _handleDioError<T>(e);
    }catch (e){
      return ApiResponse.error('Unexpected Error ${e}');
    }

  }

  // delete request
  Future<ApiResponse<T>> delete<T>({
    required String path,
    Map<String,dynamic>? queryParameter,
    dynamic data,
    Options? options
  }) async {

    try {
      final response = await apiClient.client.delete(
        path,
        queryParameters: queryParameter,
        data: data,
        options: options,
      );
      return handleResponse<T>(response);
    } on DioException catch (e){
      return _handleDioError<T>(e);
    }catch (e){
      return ApiResponse.error('Unexpected Error ${e}');
    }

  }

  // handle Response, if success and error and return response in json
  ApiResponse<T> handleResponse<T>(Response res){
    final statusCode = res.statusCode ?? 500;
    if(statusCode >= 200 && statusCode < 300){
      final json = res.data;
      return ApiResponse.success(
          json,
          statusCode: statusCode,
        message: res.statusMessage ?? 'Success'
      );
    } else {
      return ApiResponse.error(
        res.statusMessage ?? 'Server error',
            statusCode: statusCode,
      );
    }
  }

  // handles if any Dio error occurs
  ApiResponse<T> _handleDioError<T>(DioException e) {
    final resp = e.response;
    if (resp != null) {
      final status = resp.statusCode ?? 500;
      final body = resp.data;
      String message = 'Request failed with status $status';
      if (body is Map && body['message'] != null) message = body['message'].toString();
      if (body is String) message = body;
      return ApiResponse.error(message, statusCode: status);
    } else {
      // No response -> likely network error
      return ApiResponse.error(e.message ?? 'Network error');
    }
  }

}