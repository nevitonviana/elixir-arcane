import 'package:flutter_modular/flutter_modular.dart';
import 'package:mobx/mobx.dart';

import '../../core/helpers/arguments.dart';
import '../../core/result.dart';
import '../../core/ui/widgets/loader_and_message.dart';
import '../../models/recipe_model.dart';
import '../../services/receipt/receipt_service.dart';

part 'detail_drink_controller.g.dart';

class DetailDrinkController = DetailDrinkControllerBase
    with _$DetailDrinkController;

abstract class DetailDrinkControllerBase with Store {
  DetailDrinkControllerBase({required ReceiptService receiptService})
    : _receiptService = receiptService;
  final ReceiptService _receiptService;

  Future<void> deleteDrink(RecipeModel recipe) async {
    LoaderAndMessage.loaderShow("Deletando...");
    final result = await _receiptService.deleteReceipt(recipe);
    switch (result) {
      case Success<Unit>():
        LoaderAndMessage.messageInfo("Drink deletado com sucesso!");
        Modular.to.pop();
        Modular.to.pop(Arguments.updateList(recipe: recipe, action: 'delete'));
        break;
      case Failure<Unit>():
        LoaderAndMessage.messageError(result.exception.toString());
        break;
    }
    LoaderAndMessage.loaderHide();
  }
}
