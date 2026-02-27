import 'package:tq_fake_store/data/api/service/store_service.dart';
import 'package:tq_fake_store/data/mapper/product_mapper.dart';
import 'package:tq_fake_store/domain/model/product.dart';

class ApiUtil {
  final StoreService _storeService;

  ApiUtil(this._storeService);

  Future<List<Product>> getProducts() async {
    final result = await _storeService.getProducts();
    return ProductMapper.listFromApi(result);
  }
}
