import 'package:tq_fake_store/data/api/model/api_product.dart';
import 'package:tq_fake_store/domain/model/product.dart';

class ProductMapper {
  static Product fromApi(ApiProduct product) {
    return Product(
      id: product.id,
      title: product.title,
      price: product.price,
      description: product.description,
      category: product.category,
      image: product.image,
    );
  }

  static List<Product> listFromApi(List<ApiProduct> products) {
    return products.map(fromApi).toList();
  }
}
