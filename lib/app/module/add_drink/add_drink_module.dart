import 'package:flutter_modular/flutter_modular.dart';

import '../../core/image_picker/images_get_impl.dart';
import 'add_drink_controller.dart';
import 'add_drink_page.dart';

class AddDrinkModule extends Module {
  @override
  void binds(i) {
    i.addLazySingleton(AddDrinkController.new);
  }

  @override
  List<Module> get imports => [];

  @override
  void routes(r) {
    r.child(Modular.initialRoute, child: (context) => const AddDrinkPage());
  }
}
