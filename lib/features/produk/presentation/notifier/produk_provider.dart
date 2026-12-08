import 'package:boston_flavio_app/di/app_di.dart';
import 'package:boston_flavio_app/features/produk/data/produk.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final produk = FutureProvider.autoDispose<List<Produk>>((ref) async {
  return ref.watch(produkRepositoryImpl).produks();
});
