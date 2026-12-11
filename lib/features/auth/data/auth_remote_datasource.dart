import 'package:boston_flavio_app/features/auth/data/auth.dart';
import 'package:boston_flavio_app/features/auth/data/auth_with_token.dart';
import 'package:boston_flavio_app/features/auth/domain/auth_dto.dart';
import 'package:dio/dio.dart';

class AuthRemoteDatasource {
  final Dio _dio;

  AuthRemoteDatasource(this._dio);

  Future<AuthWithToken> login(AuthDto dto) async {
    try {
      final response = await _dio.post('/login', data: dto.toJson());
      if (response.statusCode == 200) {
        return AuthWithToken.fromJson(response.data as Map<String, dynamic>);
      }
      throw Exception();
    } catch (err) {
      rethrow;
    }
  }

  Future<bool> logout() async {
    try {
      final response = await _dio.post('/logout');
      if (response.statusCode == 200) {
        return true;
      }
      throw Exception();
    } catch (err) {
      rethrow;
    }
  }

  Future<Auth?> user() async {
    try {
      final response = await _dio.get('/user');
      if (response.statusCode == 200) {
        return Auth.fromJson(response.data["data"]);
      }
      return null;
    } catch (err) {
      rethrow;
    }
  }
}
