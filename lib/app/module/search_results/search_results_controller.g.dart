// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_results_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$SearchResultsController on SearchResultsControllerBase, Store {
  late final _$listReceiptsAtom = Atom(
    name: 'SearchResultsControllerBase.listReceipts',
    context: context,
  );

  @override
  List<RecipeModel> get listReceipts {
    _$listReceiptsAtom.reportRead();
    return super.listReceipts;
  }

  @override
  set listReceipts(List<RecipeModel> value) {
    _$listReceiptsAtom.reportWrite(value, super.listReceipts, () {
      super.listReceipts = value;
    });
  }

  late final _$searchDrinkAsyncAction = AsyncAction(
    'SearchResultsControllerBase.searchDrink',
    context: context,
  );

  @override
  Future<void> searchDrink({required String query}) {
    return _$searchDrinkAsyncAction.run(() => super.searchDrink(query: query));
  }

  late final _$searchForIngredientsDrinkAsyncAction = AsyncAction(
    'SearchResultsControllerBase.searchForIngredientsDrink',
    context: context,
  );

  @override
  Future<void> searchForIngredientsDrink({required List<String> ingredients}) {
    return _$searchForIngredientsDrinkAsyncAction.run(
      () => super.searchForIngredientsDrink(ingredients: ingredients),
    );
  }

  @override
  String toString() {
    return '''
listReceipts: ${listReceipts}
    ''';
  }
}
