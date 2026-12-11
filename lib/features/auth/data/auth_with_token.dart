import 'package:boston_flavio_app/features/auth/data/auth.dart';

class AuthWithToken {
  Auth? auth;
  String? token;

  AuthWithToken({this.auth, this.token});

  AuthWithToken.fromJson(Map<String, dynamic> json) {
    auth = Auth.fromJson(json['data']);
    token = json['access_token'];
  }
}
