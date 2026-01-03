import 'package:flutter_modular/flutter_modular.dart';
import 'package:mobx/mobx.dart';

import '../../core/helpers/constants.dart';
import '../../core/result.dart';
import '../../core/ui/widgets/loader_and_message.dart';
import '../../models/recipe_model.dart';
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

  @observable
  ObservableList<RecipeModel> listReceipts = ObservableList<RecipeModel>();

  @action
  Future<void> logout() async {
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

  @action
  Future<void> getReceipts() async {
    LoaderAndMessage.loaderShow("Buscando receitas...");
    listReceipts.clear();
    final result = await _receiptService.getReceipts();
    switch (result) {
      case Success<List<RecipeModel>>():
        listReceipts.addAll(result.value);
        break;
      case Failure<List<RecipeModel>>():
        LoaderAndMessage.messageError('Erro ao buscar receitas');
        break;
    }
    LoaderAndMessage.loaderHide();
  }

  @action
  Future<void> updateList({
    required RecipeModel recipe,
    required String action,
  }) async {
    switch (action) {
      case 'add':
        listReceipts.add(recipe);
        break;
      case 'delete':
        listReceipts.remove(recipe);
        break;
      case 'update':
        listReceipts.removeWhere((element) => element.id == recipe.id);
        listReceipts.add(recipe);

        break;
    }
  }
}
