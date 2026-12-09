import 'package:boston_flavio_app/features/cart/data/cart.dart';
import 'package:boston_flavio_app/features/cart/data/cart_remote_datasource.dart';
import 'package:boston_flavio_app/features/cart/domain/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDatasource _datasource;

  CartRepositoryImpl(this._datasource);

  @override
  Future<Cart> cart() {
    return _datasource.cart();
  }
}
