import 'package:flutter_modular/flutter_modular.dart';

import 'splash_page.dart';

class SplashModule extends Module {
  @override
  void binds(i) {}

  @override
  List<Module> get imports => [];

  @override
  void routes(r) {
    r.child(Modular.initialRoute, child: (context) => const SplashPage());
  }
}
