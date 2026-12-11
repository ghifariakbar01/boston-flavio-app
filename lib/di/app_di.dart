import 'package:boston_flavio_app/di/app_dio_interceptor.dart';
import 'package:boston_flavio_app/features/auth/data/auth_remote_datasource.dart';
import 'package:boston_flavio_app/features/auth/data/auth_repository_impl.dart';
import 'package:boston_flavio_app/features/cart/data/cart_remote_datasource.dart';
import 'package:boston_flavio_app/features/cart/data/cart_repository_impl.dart';
import 'package:boston_flavio_app/features/order/data/order_remote_datasource.dart';
import 'package:boston_flavio_app/features/order/data/order_repository_impl.dart';
import 'package:boston_flavio_app/features/produk/data/produk_remote_datasource.dart';
import 'package:boston_flavio_app/features/produk/data/produk_repository_impl.dart';

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// overridden in main.dart
final sharedPrefsProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(),
);

final dioProvider = Provider<Dio>((ref) {
  final prefs = ref.watch(sharedPrefsProvider);
  return Dio(BaseOptions(baseUrl: 'http://10.0.2.2:8000/api'))
    ..interceptors.add(AppDioInterceptor(prefs));
});

final authRemoteDataSource = Provider<AuthRemoteDatasource>((ref) {
  final dio = ref.watch(dioProvider);
  return AuthRemoteDatasource(dio);
});

final authRepositoryImpl = Provider<AuthRepositoryImpl>((ref) {
  return AuthRepositoryImpl(
    ref.watch(authRemoteDataSource),
    ref.watch(sharedPrefsProvider),
  );
});

final produkRemoteDataSource = Provider<ProdukRemoteDatasource>((ref) {
  final dio = ref.watch(dioProvider);
  return ProdukRemoteDatasource(dio);
});

final produkRepositoryImpl = Provider<ProdukRepositoryImpl>((ref) {
  final remoteDataSource = ref.watch(produkRemoteDataSource);
  return ProdukRepositoryImpl(remoteDataSource);
});

final cartRemoteDataSource = Provider<CartRemoteDatasource>((ref) {
  final dio = ref.watch(dioProvider);
  return CartRemoteDatasource(dio);
});

final cartRepositoryImpl = Provider<CartRepositoryImpl>((ref) {
  final remoteDataSource = ref.watch(cartRemoteDataSource);
  return CartRepositoryImpl(remoteDataSource);
});

final orderRemoteDataSource = Provider<OrderRemoteDatasource>((ref) {
  final dio = ref.watch(dioProvider);
  return OrderRemoteDatasource(dio);
});

final orderRepositoryImpl = Provider<OrderRepositoryImpl>((ref) {
  final remoteDataSource = ref.watch(orderRemoteDataSource);
  return OrderRepositoryImpl(remoteDataSource);
});
