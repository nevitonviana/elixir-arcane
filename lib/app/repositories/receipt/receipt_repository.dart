import '../../core/result.dart';
import '../../models/recipe_model.dart';

abstract class ReceiptRepository {
  Future<Result<List<RecipeModel>>> getReceipts();

  Future<Result<Unit>> addReceipt(RecipeModel recipe);

  Future<Result<Unit>> updateReceipt(RecipeModel recipe);

  Future<Result<Unit>> deleteReceipt( RecipeModel recipe);
}
