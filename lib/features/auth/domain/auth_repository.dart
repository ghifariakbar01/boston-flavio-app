import 'package:boston_flavio_app/features/auth/domain/auth_dto.dart';

import '../data/auth.dart';

// naming ngikutin guideline
/// [https://dart.dev/effective-dart/design#avoid-starting-a-function-or-method-name-with-get]
abstract class AuthRepository {
  Future<bool> login(AuthDto dto);
  Future<bool> logout();
  Future<Auth?> user();
}
