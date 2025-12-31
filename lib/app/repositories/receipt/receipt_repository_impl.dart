import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../../core/exceptions/data_exceptions.dart';
import '../../core/helpers/constants.dart';
import '../../core/result.dart';
import '../../models/recipe_model.dart';
import 'receipt_repository.dart';

class ReceiptRepositoryImpl implements ReceiptRepository {
  ReceiptRepositoryImpl({
    required FirebaseFirestore firestore,
    required FirebaseStorage storage,
  }) : _firestore = firestore,
       _storage = storage;
  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;

  @override
  Future<Result<List<RecipeModel>>> getReceipts() async {
    try {
      // await _firestore.collection('images').get();

      final result = await _firestore
          .collection(Constants.DRINKSRECEIPTFIREBASE)
          .get();
      final resultMap = result.docs
          .map<RecipeModel>((e) => RecipeModel.fromMap(e.data()))
          .toList();
      return Success(resultMap);
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied' || e.code == 'unauthenticated') {
        return Failure(DataExceptions(message: 'Permissão negada'));
      } else if (e.code == 'already-exists') {
        return Failure(DataExceptions(message: 'Receita já existe'));
      } else if (e.code == 'unavailable') {
        return Failure(DataExceptions(message: 'Serviço indisponível'));
      }
      return Failure(DataExceptions(message: 'Erro ao buscar receitas'));
    } catch (e) {
      return Failure(DataExceptions(message: 'Erro ao buscar receitas'));
    }
  }

  @override
  Future<Result<Unit>> addReceipt(RecipeModel recipe) async {
    try {
      if (recipe.image != null && recipe.image == Path) {
        _storage.ref().child(recipe.name).child(recipe.image);
      }
      await _firestore
          .collection(Constants.DRINKSRECEIPTFIREBASE)
          .doc(recipe.id)
          .set(recipe.toMap());
      return successOfUnit();
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied' || e.code == 'unauthenticated') {
        return Failure(DataExceptions(message: 'Permissão negada'));
      } else if (e.code == 'already-exists') {
        return Failure(DataExceptions(message: 'Receita já existe'));
      } else if (e.code == 'unavailable') {
        return Failure(DataExceptions(message: 'Serviço indisponível'));
      } else if (e.code == 'cancelled') {
        return Failure(DataExceptions(message: 'Operação cancelada'));
      }
      return Failure(DataExceptions(message: 'Erro ao adicionar receita'));
    } catch (e) {
      return Failure(DataExceptions(message: 'Erro ao adicionar receita'));
    }
  }

  @override
  Future<Result<Unit>> updateReceipt(RecipeModel recipe) async {
    try {
      if (recipe.image != null && recipe.image!.isNotEmpty) {
        _storage.ref().child(recipe.image.toString());
      }
      await _firestore
          .collection(Constants.DRINKSRECEIPTFIREBASE)
          .doc(recipe.id)
          .update(recipe.toMap());
      return successOfUnit();
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied' || e.code == 'unauthenticated') {
        return Failure(DataExceptions(message: 'Permissão negada'));
      } else if (e.code == 'unavailable') {
        return Failure(DataExceptions(message: 'Serviço indisponível'));
      } else if (e.code == 'cancelled') {
        return Failure(DataExceptions(message: 'Operação cancelada'));
      }
      return Failure(DataExceptions(message: 'Erro ao atualizar receita'));
    } catch (e) {
      return Failure(DataExceptions(message: 'Erro ao atualizar receita'));
    }
  }

  @override
  Future<Result<Unit>> deleteReceipt(RecipeModel recipe) async {
    try {
      // if (recipe.image != null && recipe.image!.isNotEmpty) {
      //   await _storage.ref().child(recipe.image.toString()).delete();
      // }
      await _firestore
          .collection(Constants.DRINKSRECEIPTFIREBASE)
          .doc(recipe.id)
          .delete();
      return successOfUnit();
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied' || e.code == 'unauthenticated') {
        return Failure(DataExceptions(message: 'Permissão negada'));
      } else if (e.code == 'unavailable') {
        return Failure(DataExceptions(message: 'Serviço indisponível'));
      } else if (e.code == 'cancelled') {
        return Failure(DataExceptions(message: 'Operação cancelada'));
      }
      return Failure(DataExceptions(message: 'Erro ao deletar receita'));
    } catch (e) {
      return Failure(DataExceptions(message: 'Erro ao deletar receita'));
    }
  }
}
