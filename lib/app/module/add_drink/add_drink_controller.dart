import 'package:flutter_modular/flutter_modular.dart';
import 'package:mobx/mobx.dart';

import '../../core/result.dart';
import '../../core/ui/widgets/loader_and_message.dart';
import '../../models/recipe_model.dart';
import '../../services/receipt/receipt_service.dart';

part 'add_drink_controller.g.dart';

class AddDrinkController = AddDrinkControllerBase with _$AddDrinkController;

abstract class AddDrinkControllerBase with Store {
  AddDrinkControllerBase({required ReceiptService receiptService})
    : _receiptService = receiptService;

  final ReceiptService _receiptService;

  @observable
  ObservableList ingredients = ObservableList();

  @action
  Future<void> addDrink({
    required String name,
    required List<String> ingredients,
    var image,
    String? preparationMethod,
    String? decoration,
  }) async {
    LoaderAndMessage.loaderShow("Salvando...");
    final recipeModel = RecipeModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      ingredients: ingredients,
      preparationMethod: preparationMethod,
      decoration: decoration,
      image: image,
    );

    final result = await _receiptService.addReceipt(recipeModel);
    switch (result) {
      case Success<Unit>():
        LoaderAndMessage.messageInfo("Drink salvo com sucesso!");
        Modular.to.pop(recipeModel);
        break;
      case Failure<Unit>():
        LoaderAndMessage.messageError(result.exception.toString());
        break;
    }
  }

  Future<void> updateDrink(RecipeModel recipe) async {
    LoaderAndMessage.loaderShow("Salvando...");
    final result = await _receiptService.updateReceipt(recipe);

    result.when(
      success: (value) {
        LoaderAndMessage.messageInfo("Drink Atualizado com sucesso!");
        Modular.to.pop(recipe);
      },
      failure: (exception) {
        LoaderAndMessage.messageError(exception.toString());
      },
    );
    LoaderAndMessage.loaderHide();
  }
}
