import 'package:boston_flavio_app/features/cart/data/cart_remote_datasource.dart';
import 'package:boston_flavio_app/features/cart/data/cart_repository_impl.dart';
import 'package:boston_flavio_app/features/order/data/order_remote_datasource.dart';
import 'package:boston_flavio_app/features/order/data/order_repository_impl.dart';
import 'package:boston_flavio_app/features/produk/data/produk_remote_datasource.dart';
import 'package:boston_flavio_app/features/produk/data/produk_repository_impl.dart';

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final dioProvider = Provider<Dio>(
  (ref) => Dio(BaseOptions(baseUrl: 'http://10.0.2.2:8000')),
);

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
