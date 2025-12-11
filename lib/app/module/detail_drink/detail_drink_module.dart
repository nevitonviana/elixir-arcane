import 'package:flutter_modular/flutter_modular.dart';

import 'detail_drink_controller.dart';
import 'detail_drink_page.dart';

class DetailDrinkModule extends Module {
  @override
  void binds(i) {
    i.addLazySingleton(DetailDrinkController.new);
  }

  @override
  List<Module> get imports => [];

  @override
  void routes(r) {
    r.child(
      Modular.initialRoute,
      child: (context) => DetailDrinkPage(recipeModel: r.args.data),
    );
  }
}
