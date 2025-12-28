import 'package:firebase_auth/firebase_auth.dart';

import '../../core/exceptions/data_exceptions.dart';
import '../../core/result.dart';
import 'user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  UserRepositoryImpl({required FirebaseAuth auth}) : _auth = auth;
  final FirebaseAuth _auth;

  @override
  Future<Result<Unit>> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return successOfUnit();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return Failure(DataExceptions(message: 'Usuario não encontrado'));
      } else if (e.code == 'wrong-password') {
        return Failure(DataExceptions(message: 'Senha incorreta'));
      } else {
        return Failure(DataExceptions(message: 'Erro ao fazer login'));
      }
    } catch (e) {
      return Failure(DataExceptions(message: 'Erro ao fazer login'));
    }
  }

  @override
  Future<Result<Unit>> register(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return successOfUnit();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return Failure(DataExceptions(message: 'Senha fraca'));
      } else if (e.code == 'email-already-in-use') {
        return Failure(DataExceptions(message: 'Email já em uso'));
      } else {
        return Failure(DataExceptions(message: 'Erro ao cadastrar usuário'));
      }
    } catch (e) {
      return Failure(DataExceptions(message: 'Erro ao cadastrar usuário'));
    }
  }

  @override
  Future<Result<Unit>> logout() async {
    try {
      await _auth.signOut();
      return successOfUnit();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return Failure(DataExceptions(message: 'Usuario não encontrado'));
      } else {
        return Failure(DataExceptions(message: 'Erro ao fazer logout'));
      }
    } catch (e) {
      return Failure(DataExceptions(message: 'Erro ao fazer logout'));
    }
  }

  @override
  Future<Result<Unit>> verifyLogin() async {
    try {
      final result = _auth.currentUser?.uid;
      if (result != null) {
        return successOfUnit();
      } else {
        return Failure(DataExceptions(message: 'Usuario não logado'));
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return Failure(DataExceptions(message: 'Usuario não encontrado'));
      } else {
        return Failure(DataExceptions(message: 'Erro ao fazer login'));
      }
    } catch (e) {
      return Failure(DataExceptions(message: 'Erro ao fazer login'));
    }
  }
}
