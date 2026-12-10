import 'package:boston_flavio_app/features/order/data/order.dart';
import 'package:boston_flavio_app/features/order/data/order_remote_datasource.dart';
import 'package:boston_flavio_app/features/order/domain/order_dto.dart';
import 'package:boston_flavio_app/features/order/domain/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDatasource _datasource;

  OrderRepositoryImpl(this._datasource);

  @override
  Future<bool> order(OrderDto dto) {
    return _datasource.order(dto);
  }

  @override
  Future<bool> completeOrder(String transactionId) {
    return _datasource.completeOrder(transactionId);
  }

  @override
  Future<Order> ongoing() {
    return _datasource.ongoing();
  }
}
