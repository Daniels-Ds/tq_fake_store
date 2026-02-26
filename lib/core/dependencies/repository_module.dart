import 'package:tq_fake_store/core/dependencies/api_module.dart';
import 'package:tq_fake_store/data/repository/product_data_repository.dart';
import 'package:tq_fake_store/domain/repository/product_repository.dart';

class RepositoryModule {
  static ProductRepository? _productRepository;

  static ProductRepository productRepository() {
    return _productRepository ??
        (_productRepository = ProductDataRepository(ApiModule.apiUtil()));
  }
}
