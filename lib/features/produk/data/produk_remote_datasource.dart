import 'package:boston_flavio_app/features/produk/data/produk.dart';
import 'package:dio/dio.dart';

class ProdukRemoteDatasource {
  final Dio _dio;

  ProdukRemoteDatasource(this._dio);

  Future<List<Produk>> produks() async {
    final response = await _dio.get('/produk');
    if (response.statusCode == 200) {
      return (response.data["data"] as List)
          .map((e) => Produk.fromJson(e))
          .toList();
    } else {
      return [];
    }
    // exception dio nanti dicatch di interceptors
  }
}
