import 'package:flutter_modular/flutter_modular.dart';

import '../../../app_module.dart';
import '../../core/helpers/constants.dart';
import 'home_controller.dart';
import 'home_page.dart';
import 'widget/search_for_ingredients.dart';

class HomeModule extends Module {
  @override
  void binds(i) {
    i.addLazySingleton(HomeController.new);
  }

  @override
  List<Module> get imports => [AppModule()];

  @override
  void routes(r) {
    r.child(
      Modular.initialRoute,
      child: (context) => HomePage(recipeUpdate: r.args.data),
    );
    r.child(
      Constants.SEARCHRFORINGREDIENTS,
      child: (context) => const SearchForIngredients(),
    );
  }
}
