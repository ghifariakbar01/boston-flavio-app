import 'dart:async';

import 'package:boston_flavio_app/di/app_di.dart';
import 'package:boston_flavio_app/features/order/data/order.dart';
import 'package:boston_flavio_app/features/order/domain/order_dto.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final order = AsyncNotifierProvider<OrderNotifier, Order?>(OrderNotifier.new);

class OrderNotifier extends AsyncNotifier<Order?> {
  OrderNotifier();
  @override
  FutureOr<Order?> build() {
    return ref.watch(orderRepositoryImpl).ongoing();
  }

  Future<void> startOrder(OrderDto dto) async {
    state = const AsyncLoading();

    if (await ref.watch(orderRepositoryImpl).order(dto)) {
      state = await AsyncValue.guard(() async {
        return ref.read(orderRepositoryImpl).ongoing();
      });
    } else {
      state = AsyncValue.error(
        Exception('Payment could not'),
        StackTrace.current,
      );
    }
  }

  Future<void> completeOrder(String transactionId) async {
    state = const AsyncLoading();

    if (await ref.watch(orderRepositoryImpl).completeOrder(transactionId)) {
      state = await AsyncValue.guard(() async {
        return ref.read(orderRepositoryImpl).ongoing();
      });
    } else {
      state = AsyncValue.error(Exception('Payment failed'), StackTrace.current);
    }
  }
}
