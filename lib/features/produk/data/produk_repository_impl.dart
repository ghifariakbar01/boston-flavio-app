import 'package:boston_flavio_app/features/produk/data/produk.dart';
import 'package:boston_flavio_app/features/produk/data/produk_remote_datasource.dart';
import 'package:boston_flavio_app/features/produk/domain/produk_repository.dart';

class ProdukRepositoryImpl implements ProdukRepository {
  final ProdukRemoteDatasource _datasource;

  ProdukRepositoryImpl(this._datasource);

  @override
  Future<List<Produk>> produks() {
    return _datasource.produks();
  }

  //
}
