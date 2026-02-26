
import 'package:tq_fake_store/data/api/api_util.dart';
import 'package:tq_fake_store/domain/model/product.dart';
import 'package:tq_fake_store/domain/repository/product_repository.dart';

class ProductDataRepository extends ProductRepository {
  final ApiUtil _apiUtil;

  ProductDataRepository(this._apiUtil);

  @override
  Future<Product> getProduct({required int id}) {
    return _apiUtil.getProduct(id: id);
  }
}