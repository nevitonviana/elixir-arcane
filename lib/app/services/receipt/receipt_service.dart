import '../../core/result.dart';
import '../../models/recipe_model.dart';

abstract class ReceiptService {
  Future<Result<List<RecipeModel>>> getReceipts();

  Future<Result<List<RecipeModel>>> searchReceipts(String query);

  Future<Result<List<RecipeModel>>> searchForIngredientsReceipts(
    List<String> ingredients,
  );

  Future<Result<Unit>> addReceipt(RecipeModel recipe);

  Future<Result<Unit>> updateReceipt(RecipeModel recipe);

  Future<Result<Unit>> deleteReceipt(RecipeModel recipe);
}
