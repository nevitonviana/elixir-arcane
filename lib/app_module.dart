import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_modular/flutter_modular.dart';

import 'app/core/helpers/constants.dart';
import 'app/module/add_drink/add_drink_module.dart';
import 'app/module/detail_drink/detail_drink_module.dart';
import 'app/module/home/home_module.dart';
import 'app/module/login/login_module.dart';
import 'app/module/search_results/search_results_module.dart';
import 'app/module/splash/splash_module.dart';
import 'app/repositories/receipt/receipt_repository.dart';
import 'app/repositories/receipt/receipt_repository_impl.dart';
import 'app/repositories/user/user_repository.dart';
import 'app/repositories/user/user_repository_impl.dart';
import 'app/services/receipt/receipt_service.dart';
import 'app/services/receipt/receipt_service_impl.dart';
import 'app/services/user/user_service.dart';
import 'app/services/user/user_service_impl.dart';

class AppModule extends Module {
  @override
  void binds(i) {}

  @override
  void exportedBinds(Injector i) {
    // cloud
    i.addInstance(FirebaseStorage.instance);
    i.addInstance(FirebaseFirestore.instance);
    i.addLazySingleton<ReceiptRepository>(ReceiptRepositoryImpl.new);
    i.addLazySingleton<ReceiptService>(ReceiptServiceImpl.new);
    // User
    i.addInstance(FirebaseAuth.instance);
    i.addLazySingleton<UserRepository>(UserRepositoryImpl.new);
    i.addLazySingleton<UserService>(UserServiceImpl.new);
    super.exportedBinds(i);
  }

  @override
  void routes(r) {
    r.module(Constants.SPLASH, module: SplashModule());
    r.module(Constants.LOGIN, module: LoginModule());
    r.module(Constants.HOME, module: HomeModule());
    r.module(Constants.DETAILDRINK, module: DetailDrinkModule());
    r.module(Constants.SEARCHRESULTS, module: SearchResultsModule());
    r.module(Constants.ADDDRINKS, module: AddDrinkModule());
  }
}
