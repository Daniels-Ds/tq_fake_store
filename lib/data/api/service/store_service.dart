import 'package:dio/dio.dart';
import 'package:tq_fake_store/data/api/model/api_product.dart';
import 'package:tq_fake_store/data/api/request/get_product_body.dart';

class StoreService {
  static const _BASE_URL = "https://fakestoreapi.com/products";

  final Dio _dio = Dio(BaseOptions(baseUrl: _BASE_URL));

  Future<ApiProduct> getProduct(GetProductBody body) async {
    final response = await _dio.get('/json', queryParameters: body.toApi());
    return ApiProduct.fromApi(response.data);
  }
}
