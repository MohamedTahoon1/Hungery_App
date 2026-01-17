import 'package:dio/dio.dart';
import 'package:hungery/core/utils/pref_helper.dart';

class DioClient {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: Duration(seconds: 1),
      receiveTimeout: Duration(seconds: 1),

      baseUrl: "https://sonic-zdi0.onrender.com/api",
      headers: {"content-type": "application/json"},
    ),
  );

  DioClient() {
    // You can add interceptors or other configurations here if needed
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async{
          final token = await PrefHelper.getToken();
          if ( token != null && token.isNotEmpty) {
            options.headers["Authorizatio"] = "Bearer $token";
          }

          return handler.next(options);
        },
      ),
    );
  }

  Dio get dio => _dio;
}
