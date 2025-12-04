import '../../core/exceptions/data_exceptions.dart';
import '../../core/result.dart';
import '../../models/recipe_model.dart';
import '../../repositories/receipt/receipt_repository.dart';
import 'receipt_service.dart';

class ReceiptServiceImpl implements ReceiptService {
  final ReceiptRepository _receiptRepository;

  ReceiptServiceImpl({required ReceiptRepository receiptRepository})
    : _receiptRepository = receiptRepository;

  late List<RecipeModel> _listReceipts = [];

  @override
  Future<Result<List<RecipeModel>>> getReceipts() async {
    final result = await _receiptRepository.getReceipts();

    if (result is Success<List<RecipeModel>>) {
      _listReceipts = result.value;
      return Success(_listReceipts);
    } else {

      return result as Failure<List<RecipeModel>>;
    }
  }

  @override
  Future<Result<List<RecipeModel>>> searchReceipts(String query) async {
    final result = _listReceipts
        .where((recipe) => recipe.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    return Success(result);
  }

  @override
  Future<Result<List<RecipeModel>>> searchForIngredientsReceipts(
      List<String> ingredients,
      ) async {
    try {

      final search = ingredients.map((e) => e.toLowerCase().trim()).toList();

      final filtered =_listReceipts
          .where((recipe) {
        final recipeIngredients = recipe.ingredients
            .map((e) => e.toLowerCase().trim())
            .toList();

        final hasAll = search.every(recipeIngredients.contains);

        return hasAll;
      })
          .toList();

      return Success(filtered);

    } catch (e) {
      return Failure(DataExceptions(message: 'Erro ao filtrar receitas'));
    }
  }


  @override
  Future<Result<Unit>> addReceipt(RecipeModel recipe) =>
      _receiptRepository.addReceipt(recipe);

  @override
  Future<Result<Unit>> updateReceipt(RecipeModel recipe) =>
      _receiptRepository.updateReceipt(recipe);

  @override
  Future<Result<Unit>> deleteReceipt(RecipeModel recipe) =>
      _receiptRepository.deleteReceipt(recipe);
}
