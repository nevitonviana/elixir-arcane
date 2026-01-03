import '../../models/recipe_model.dart';

class Arguments {
  Arguments.searchDrinks({this.search, this.ingredientsSearch})
    : action = null,
      recipe = null;

  Arguments.updateList({this.action, this.recipe})
    : search = null,
      ingredientsSearch = null;
  final String? search;
  final List<String>? ingredientsSearch;
  final String? action;
  final RecipeModel? recipe;
}
