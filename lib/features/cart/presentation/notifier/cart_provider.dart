import 'package:boston_flavio_app/di/app_di.dart';
import 'package:boston_flavio_app/features/cart/data/cart.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final cart = FutureProvider.autoDispose<Cart>((ref) async {
  return ref.watch(cartRepositoryImpl).cart();
});
