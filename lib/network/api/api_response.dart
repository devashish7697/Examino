class ApiResponse<T> {
  final T? data;
  final int statusCode;
  final String? message;
  final String? error;
  final bool success;

  ApiResponse({
    this.message,
    this.error,
    required this.statusCode,
    this.data,
  }) : success = statusCode >= 200 && statusCode < 300;

  factory ApiResponse.success(T? data, { String? message, int statusCode = 200 }){
    return ApiResponse(
      data: data,
      statusCode: statusCode,
      message: message ?? 'Success',
    );
  }

  factory ApiResponse.error( String message, { int statusCode = 400 }){
    return ApiResponse(
      statusCode: statusCode,
      message: message,
    );
  }

}

