import 'package:boston_flavio_app/features/order/domain/order_dto.dart';

import '../data/order.dart';

// naming ngikutin guideline
/// [https://dart.dev/effective-dart/design#avoid-starting-a-function-or-method-name-with-get]
abstract class OrderRepository {
  Future<bool> order(OrderDto dto);
  Future<bool> completeOrder(String transactionId);
  Future<Order> ongoing();
}
