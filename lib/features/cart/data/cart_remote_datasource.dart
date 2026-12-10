import 'package:boston_flavio_app/features/cart/data/cart.dart';
import 'package:dio/dio.dart';

class CartRemoteDatasource {
  final Dio _dio;

  CartRemoteDatasource(this._dio);

  Future<Cart> cart() async {
    try {
      final response = await _dio.get('/cart');
      if (response.statusCode == 200) {
        return Cart.fromJson(response.data["data"][0]);
      }
      throw Exception();
    } catch (err) {
      // print('err $err');
      rethrow;
    }
  }
}
