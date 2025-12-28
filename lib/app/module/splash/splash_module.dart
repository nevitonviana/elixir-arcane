import 'package:flutter_modular/flutter_modular.dart';

import '../../../app_module.dart';
import 'splash_controller.dart';
import 'splash_page.dart';

class SplashModule extends Module {
  @override
  void binds(i) {
    i.addLazySingleton(SplashController.new);
  }

  @override
  List<Module> get imports => [AppModule()];

  @override
  void routes(r) {
    r.child(Modular.initialRoute, child: (context) => const SplashPage());
  }
}
