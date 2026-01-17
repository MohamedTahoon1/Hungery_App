import 'package:dio/dio.dart';
import 'package:hungery/core/network/api_error.dart';
import 'package:hungery/core/network/api_exception.dart';
import 'package:hungery/core/network/api_server.dart';
import 'package:hungery/core/utils/pref_helper.dart';
import 'package:hungery/features/auth/data/user_model.dart';

class UserRepo {
  final ApiServer apiServer = ApiServer();

  Future<dynamic> login(String email, String password) async {
    try {
      final response = await apiServer.post('/login', {
        'email': email,
        'password': password,
      });

      if (response is ApiError) {
        throw response;
      }

      if (response is Map<String, dynamic>) {
        final msg = response["message"];
        final code = response["code"];
        final data = response["data"];

        if (code != 200 || data == null) {
          throw ApiError(message: msg);
        }

        final user = UserModel.fromJson(data);
        if (user.token != null) {
          await PrefHelper.saveToken(user.token!);
        }
        return user;
      } else {
        throw ApiError(message: 'UnExpected Error from Server');
      }
    } on DioError catch (e) {
      throw ApiException.handlererror(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  Future<dynamic> signUp(String name, String email, String password) async {
    try {
      final respone = await apiServer.post('/register', {
        'name': name,
        'email': email,
        'password': password,
      });

      if (respone is ApiError) {
        throw respone;
      }
      if (respone is Map<String, dynamic>) {
        final msg = respone['message'];
        if (respone != 200 && respone != 201) {
          throw ApiError(message: msg);
        }
        final user = UserModel.fromJson(respone["data"]);
        if (user.token != null) {
          await PrefHelper.saveToken(user.token!);
        }
        return user;
      }
    } on DioError catch (e) {
      throw ApiException.handlererror(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
}
