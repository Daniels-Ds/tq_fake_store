import 'package:tq_fake_store/data/api/api_util.dart';
import 'package:tq_fake_store/data/api/service/store_service.dart';

class ApiModule {
  static ApiUtil? _apiUtil;

  static ApiUtil apiUtil() {
    return _apiUtil ?? (_apiUtil = ApiUtil(StoreService()));
  }
}
