import 'package:boston_flavio_app/features/order/data/order.dart';
import 'package:boston_flavio_app/features/order/domain/order_dto.dart';
import 'package:dio/dio.dart';

class OrderRemoteDatasource {
  final Dio _dio;

  OrderRemoteDatasource(this._dio);

  Future<bool> order(OrderDto dto) async {
    try {
      final response = await _dio.post('/order', data: dto.toJson());
      if (response.statusCode == 200) {
        return true;
      }
      throw Exception();
    } catch (err) {
      rethrow;
    }
  }

  Future<bool> completeOrder(String transactionId) async {
    try {
      final response = await _dio.post(
        '/order_complete',
        data: {'transaction_id': transactionId},
      );
      if (response.statusCode == 201) {
        return true;
      }
      throw Exception();
    } catch (err) {
      rethrow;
    }
  }

  Future<Order> ongoing() async {
    try {
      final response = await _dio.get('/order');
      if (response.statusCode == 200) {
        return Order.fromJson(response.data["data"]);
      }
      throw Exception();
    } catch (err) {
      rethrow;
    }
  }
}
