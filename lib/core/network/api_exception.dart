import 'package:dio/dio.dart';
import 'package:hungery/core/network/api_error.dart';

class ApiException {
  static ApiError handlererror(DioError error) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;

    if (data is Map<String, dynamic> && data["message"] != null) {
      return ApiError(message: data["message"], code: statusCode);
    }
    switch (error.type) {
      case DioErrorType.connectionError:
        return ApiError(message: "Bad Connection");
      case DioErrorType.badResponse:
        return ApiError(message: error.toString());
      default:
        return ApiError(message: "Something went wrong");
    }
  }
}
