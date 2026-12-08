import '../data/produk.dart';

// naming ngikutin guideline
/// [https://dart.dev/effective-dart/design#avoid-starting-a-function-or-method-name-with-get]
abstract class ProdukRepository {
  Future<List<Produk>> produks();
}
