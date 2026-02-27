import 'package:dio/dio.dart';
import 'package:tq_fake_store/data/api/model/api_product.dart';

class StoreService {
  static const _base_url = "https://fakestoreapi.com/";

  final Dio _dio = Dio(BaseOptions(baseUrl: _base_url));

  Future<List<ApiProduct>> getProducts() async {
    final response = await _dio.get('products');
    final data = response.data as List;

    return data
        .map((item) => ApiProduct.fromApi(item as Map<String, dynamic>))
        .toList();
  }
}
