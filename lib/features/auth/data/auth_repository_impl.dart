import 'dart:convert';

import 'package:boston_flavio_app/features/auth/data/auth.dart';
import 'package:boston_flavio_app/features/auth/data/auth_remote_datasource.dart';
import 'package:boston_flavio_app/features/auth/domain/auth_dto.dart';
import 'package:boston_flavio_app/features/auth/domain/auth_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource _datasource;
  final SharedPreferences _sharedPreferences;

  AuthRepositoryImpl(this._datasource, this._sharedPreferences);

  @override
  Future<bool> login(AuthDto dto) async {
    try {
      final response = await _datasource.login(dto);
      await _sharedPreferences.setString(
        'user',
        jsonEncode(response.auth?.toJson()),
      );
      await _sharedPreferences.setString('token', response.token ?? "");
      return true;
    } catch (err) {
      rethrow;
    }
  }

  @override
  Future<bool> logout() async {
    if (await _datasource.logout()) {
      await _sharedPreferences.remove('user');
      return true;
    }
    throw Exception();
  }

  @override
  Future<Auth?> user() async {
    final storedUser = _sharedPreferences.getString('user');
    if (kDebugMode) {
      print('storedUser $storedUser');
    }
    if (storedUser != null) {
      return Auth.fromJson(jsonDecode(storedUser));
    } else {
      if (_sharedPreferences.getString('token') == null) {
        return null;
      }

      final remoteUser = await _datasource.user();
      if (remoteUser == null) return null;
      await _sharedPreferences.setString(
        'user',
        jsonEncode(remoteUser.toJson()),
      );

      return remoteUser;
    }
  }
}
