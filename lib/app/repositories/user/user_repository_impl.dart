import 'package:firebase_auth/firebase_auth.dart';

import '../../core/exeptions/data_exception.dart';
import '../../core/result.dart';
import 'user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final FirebaseAuth _auth;

  UserRepositoryImpl({required FirebaseAuth auth}) : _auth = auth;

  @override
  Future<Result<Unit>> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return successOfUnit();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw Failure(DataException(message: 'Usuario não encontrado'));
      } else if (e.code == 'wrong-password') {
        throw Failure(DataException(message: 'Senha incorreta'));
      } else {
        throw Failure(DataException(message: 'Erro ao fazer login'));
      }
    } catch (e) {
      throw Failure(DataException(message: 'Erro ao fazer login'));
    }
  }

  @override
  Future<Result<Unit>> register(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      return successOfUnit();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw Failure(DataException(message: 'Senha fraca'));
      } else if (e.code == 'email-already-in-use') {
        throw Failure(DataException(message: 'Email já em uso'));
      } else {
        throw Failure(DataException(message: 'Erro ao cadastrar usuário'));
      }
    } catch (e) {
      throw Failure(DataException(message: 'Erro ao cadastrar usuário'));
    }
  }

  @override
  Future<Result<Unit>> logout() async {
    try {
      await _auth.signOut();
      return successOfUnit();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw Failure(DataException(message: 'Usuario não encontrado'));
      } else {
        throw Failure(DataException(message: 'Erro ao fazer logout'));
      }
    } catch (e) {
      throw Failure(DataException(message: 'Erro ao fazer logout'));
    }
  }
}
