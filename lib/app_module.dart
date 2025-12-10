import 'package:flutter_modular/flutter_modular.dart';

import 'app/core/helpers/constants.dart';
import 'app/module/home/home_module.dart';
import 'app/module/login/login_module.dart';

class AppModule extends Module {
  @override
  void binds(i) {}

  @override
  void routes(r) {
    r.module('/', module: HomeModule());
    r.module(Constants.LOGIN, module: LoginModule());
  }
}
