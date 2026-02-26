import 'package:dio/dio.dart';
import 'package:tq_fake_store/data/api/model/api_product.dart';
import 'package:tq_fake_store/data/api/request/get_product_body.dart';

class StoreService {
  static const _BASE_URL = "https://fakestoreapi.com/products";

  final Dio _dio = Dio(BaseOptions(baseUrl: _BASE_URL));

  Future<List<ApiProduct>> getProducts(GetProductBody body) async {
    final response = await _dio.get('/');
    final data = response.data as List;

    return data.map((item) => ApiProduct.fromApi(item as Map<String, dynamic>)).toList();
  }
}
