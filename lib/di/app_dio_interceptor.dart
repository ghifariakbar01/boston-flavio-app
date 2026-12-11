import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppDioInterceptor extends Interceptor {
  final SharedPreferences _preferences;

  AppDioInterceptor(this._preferences);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final String token = _preferences.getString('token') ?? '';
    options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      // Handle unauthorized / refresh token here
    }
    handler.next(err);
  }
}
