import 'package:flutter_modular/flutter_modular.dart';

import '../../../app_module.dart';
import 'search_results_controller.dart';
import 'search_results_page.dart';

class SearchResultsModule extends Module {
  @override
  void binds(i) {
    i.addLazySingleton(SearchResultsController.new);
  }

  @override
  List<Module> get imports => [AppModule()];

  @override
  void routes(r) {
    r.child(
      Modular.initialRoute,
      child: (context) => SearchResultsPage(search: r.args.data),
    );
  }
}
