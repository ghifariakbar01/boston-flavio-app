import 'dart:async';

import 'package:boston_flavio_app/di/app_di.dart';
import 'package:boston_flavio_app/features/auth/data/auth.dart';
import 'package:boston_flavio_app/features/auth/domain/auth_dto.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final authProvider = AsyncNotifierProvider<AuthNotifier, Auth?>(
  AuthNotifier.new,
);

class AuthNotifier extends AsyncNotifier<Auth?> {
  AuthNotifier();
  @override
  FutureOr<Auth?> build() async {
    return ref.watch(authRepositoryImpl).user();
  }

  Future<void> login(AuthDto dto) async {
    state = const AsyncLoading();

    if (await ref.watch(authRepositoryImpl).login(dto)) {
      state = await AsyncValue.guard(() async {
        return ref.watch(authRepositoryImpl).user();
      });
    } else {
      state = AsyncValue.error(
        Exception('Unable to login currently'),
        StackTrace.current,
      );
    }
  }

  Future<void> logout(String transactionId) async {
    state = const AsyncLoading();

    if (await ref.watch(authRepositoryImpl).logout()) {
      state = const AsyncValue.data(null);
    } else {
      state = AsyncValue.error(Exception('Logout failed'), StackTrace.current);
    }
  }
}
