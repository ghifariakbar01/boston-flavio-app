import '../data/cart.dart';

// naming ngikutin guideline
/// [https://dart.dev/effective-dart/design#avoid-starting-a-function-or-method-name-with-get]
abstract class CartRepository {
  Future<Cart> cart();
}
