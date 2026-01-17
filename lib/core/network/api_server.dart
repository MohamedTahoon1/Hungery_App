import 'package:dio/dio.dart';
import 'package:hungery/core/network/api_exception.dart';
import 'package:hungery/core/network/dio_client.dart';

class ApiServer {
  final DioClient _dioClient = DioClient();

  Future<dynamic> get(String endpoint) async {
    try {
      final response = await _dioClient.dio.get(endpoint);
      return response.data;
    } on DioError catch (e) {
      return ApiException.handlererror(e);
    }
  }


  Future<dynamic> post(String endpoint, Map<String, dynamic> body) async {
    try {
      final response = await _dioClient.dio.post(endpoint, data: body);
      return response.data;
    } on DioError catch (e) {
      return ApiException.handlererror(e);
    }
  }




  Future<dynamic> put(String endpoint, Map<String, dynamic> body) async {
    try {
      final response = await _dioClient.dio.put(endpoint,data: body);
      return response.data;
    } on DioError catch (e) {
      return ApiException.handlererror(e);
    }
  }



  Future<dynamic> delet(String endpoint, Map<String, dynamic> body) async {
    try {
      final response = await _dioClient.dio.delete(endpoint, data: body);
      return response.data;
    } on DioError catch (e) {
      return ApiException.handlererror(e);
    }
  }
}
