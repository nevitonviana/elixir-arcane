// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_drink_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$AddDrinkController on AddDrinkControllerBase, Store {
  late final _$ingredientsAtom = Atom(
    name: 'AddDrinkControllerBase.ingredients',
    context: context,
  );

  @override
  ObservableList<dynamic> get ingredients {
    _$ingredientsAtom.reportRead();
    return super.ingredients;
  }

  @override
  set ingredients(ObservableList<dynamic> value) {
    _$ingredientsAtom.reportWrite(value, super.ingredients, () {
      super.ingredients = value;
    });
  }

  late final _$addDrinkAsyncAction = AsyncAction(
    'AddDrinkControllerBase.addDrink',
    context: context,
  );

  @override
  Future<void> addDrink({
    required String name,
    required List<String> ingredients,
    dynamic image,
    String? preparationMethod,
    String? decoration,
  }) {
    return _$addDrinkAsyncAction.run(
      () => super.addDrink(
        name: name,
        ingredients: ingredients,
        image: image,
        preparationMethod: preparationMethod,
        decoration: decoration,
      ),
    );
  }

  @override
  String toString() {
    return '''
ingredients: ${ingredients}
    ''';
  }
}
