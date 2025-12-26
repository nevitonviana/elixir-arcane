import '../../core/result.dart';

abstract class UserRepository {
  Future<Result<Unit>> login(String email, String password);

  Future<Result<Unit>> register(String email, String password);

  Future<Result<Unit>> verifyLogin();

  Future<Result<Unit>> logout();
}
