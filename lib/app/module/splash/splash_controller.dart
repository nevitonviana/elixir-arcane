import 'package:flutter_modular/flutter_modular.dart';
import 'package:mobx/mobx.dart';

import '../../core/helpers/constants.dart';
import '../../core/result.dart';
import '../../services/user/user_service.dart';

part 'splash_controller.g.dart';

class SplashController = SplashControllerBase with _$SplashController;

abstract class SplashControllerBase with Store {
  SplashControllerBase({required UserService userService})
    : _userService = userService;

  final UserService _userService;

  void init() {
    verifyLogin();
  }

  Future<void> verifyLogin() async {
    final result = await _userService.verifyLogin();
    switch (result) {
      case Success<Unit>():
        Modular.to.pushNamedAndRemoveUntil(Constants.HOME, (route) => false);
        break;
      case Failure<Unit>():
        Modular.to.pushNamedAndRemoveUntil(Constants.LOGIN, (route) => false);
        break;
    }
  }
}
