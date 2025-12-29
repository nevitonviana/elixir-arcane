import 'package:mobx/mobx.dart';

import '../../core/result.dart';
import '../../core/ui/widgets/loader_and_message.dart';
import '../../models/recipe_model.dart';
import '../../services/receipt/receipt_service.dart';

part 'search_results_controller.g.dart';

class SearchResultsController = SearchResultsControllerBase
    with _$SearchResultsController;

abstract class SearchResultsControllerBase with Store {
  SearchResultsControllerBase({required ReceiptService receiptService})
    : _receiptService = receiptService;

  final ReceiptService _receiptService;

  @observable
  List<RecipeModel> listReceipts = [];

  @action
  Future<void> searchDrink({required String query}) async {
    print('query: $query');
    listReceipts.clear();
    LoaderAndMessage.loaderShow("Buscando...");
    final result = await _receiptService.searchReceipts(query);
    print('result: $result');
    switch (result) {
      case Success<List<RecipeModel>>():
        listReceipts = result.value;
        break;
      case Failure<List<RecipeModel>>():
        LoaderAndMessage.messageError(result.error.toString());
        break;
    }
    LoaderAndMessage.loaderHide();
  }

  @action
  Future<void> searchForIngredientsDrink({
    required List<String> ingredients,
  }) async {
    listReceipts.clear();
    LoaderAndMessage.loaderShow("Buscando...");
    final result = await _receiptService.searchForIngredientsReceipts(
      ingredients,
    );
    switch (result) {
      case Success<List<RecipeModel>>():
        listReceipts = result.value;
        break;
      case Failure<List<RecipeModel>>():
        LoaderAndMessage.messageError(result.error.toString());
        break;
    }
    LoaderAndMessage.loaderHide();
  }
}
