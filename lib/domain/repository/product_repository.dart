import 'package:tq_fake_store/domain/model/product.dart';

abstract class DayRepository {
  Future<Product> getProduct({required double id});
}
