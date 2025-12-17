import 'package:flutter_modular/flutter_modular.dart';

import 'app/core/helpers/constants.dart';
import 'app/module/detail_drink/detail_drink_module.dart';
import 'app/module/home/home_module.dart';
import 'app/module/login/login_module.dart';
import 'app/module/search_results/search_results_module.dart';

class AppModule extends Module {
  @override
  void binds(i) {}

  @override
  void routes(r) {
    r.module('/login', module: LoginModule());
    r.module(Constants.HOME, module: HomeModule());
    r.module(Constants.DETAILDRINK, module: DetailDrinkModule());
    r.module('/', module: SearchResultsModule());
  }
}
