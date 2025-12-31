import 'package:flutter_modular/flutter_modular.dart';
import 'package:mobx/mobx.dart';

import '../../core/helpers/constants.dart';
import '../../core/result.dart';
import '../../core/ui/widgets/loader_and_message.dart';
import '../../services/user/user_service.dart';

part 'login_controller.g.dart';

class LoginController = LoginControllerBase with _$LoginController;

abstract class LoginControllerBase with Store {
  LoginControllerBase({required UserService service}) : _service = service;

  final UserService _service;

  @action
  Future<void> login({required String email, required String password}) async {
    LoaderAndMessage.loaderShow('Logando...');
    final result = await _service.login(email, password);
    switch (result) {
      case Success<Unit>():
        Modular.to.pushNamedAndRemoveUntil(Constants.HOME, (route) => false);
        break;
      case Failure<Unit>():
        LoaderAndMessage.messageError(result.exception.toString());
        break;
    }
    LoaderAndMessage.loaderHide();
  }
}
