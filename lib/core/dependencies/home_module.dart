import 'package:shared_preferences/shared_preferences.dart';
import 'package:tq_fake_store/core/dependencies/repository_module.dart';
import 'package:tq_fake_store/domain/state/home_state.dart';

class HomeModule {
  static HomeState homeState(SharedPreferences prefs) {
    return HomeState(
      productRepository: RepositoryModule.productRepository(),
      prefs: prefs,
    );
  }
}
