import 'package:flutter_modular/flutter_modular.dart';
import 'package:mobx/mobx.dart';

import '../../core/helpers/constants.dart';
import '../../core/result.dart';
import '../../core/ui/widgets/loader_and_message.dart';
import '../../services/receipt/receipt_service.dart';
import '../../services/user/user_service.dart';

part 'home_controller.g.dart';

class HomeController = HomeControllerBase with _$HomeController;

abstract class HomeControllerBase with Store {
  HomeControllerBase({
    required UserService userService,
    required ReceiptService receiptService,
  }) : _userService = userService,
       _receiptService = receiptService;

  final UserService _userService;
  final ReceiptService _receiptService;

  void logout() async {
    LoaderAndMessage.loaderShow("Saindo...");
    final result = await _userService.logout();
    switch (result) {
      case Success<Unit>():
        Modular.to.pushNamedAndRemoveUntil(Constants.LOGIN, (route) => false);
        break;
      case Failure<Unit>():
        LoaderAndMessage.messageError('Erro ao fazer logout');
        Modular.to.pushNamedAndRemoveUntil(Constants.LOGIN, (route) => false);
        break;
    }
    LoaderAndMessage.loaderHide();
  }
}
