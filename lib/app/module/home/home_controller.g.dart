// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$HomeController on HomeControllerBase, Store {
  late final _$listReceiptsAtom = Atom(
    name: 'HomeControllerBase.listReceipts',
    context: context,
  );

  @override
  ObservableList<RecipeModel> get listReceipts {
    _$listReceiptsAtom.reportRead();
    return super.listReceipts;
  }

  @override
  set listReceipts(ObservableList<RecipeModel> value) {
    _$listReceiptsAtom.reportWrite(value, super.listReceipts, () {
      super.listReceipts = value;
    });
  }

  late final _$logoutAsyncAction = AsyncAction(
    'HomeControllerBase.logout',
    context: context,
  );

  @override
  Future<void> logout() {
    return _$logoutAsyncAction.run(() => super.logout());
  }

  late final _$getReceiptsAsyncAction = AsyncAction(
    'HomeControllerBase.getReceipts',
    context: context,
  );

  @override
  Future<void> getReceipts() {
    return _$getReceiptsAsyncAction.run(() => super.getReceipts());
  }

  late final _$updateListAsyncAction = AsyncAction(
    'HomeControllerBase.updateList',
    context: context,
  );

  @override
  Future<void> updateList({
    required RecipeModel recipe,
    required String action,
  }) {
    return _$updateListAsyncAction.run(
      () => super.updateList(recipe: recipe, action: action),
    );
  }

  @override
  String toString() {
    return '''
listReceipts: ${listReceipts}
    ''';
  }
}
