import 'package:tq_fake_store/domain/model/product.dart';

abstract class ProductRepository {
  Future<Product> getProduct({required int id});
}
