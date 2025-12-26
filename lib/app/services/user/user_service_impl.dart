import '../../core/result.dart';
import '../../repositories/user/user_repository.dart';
import 'user_service.dart';

class UserServiceImpl implements UserService {
  UserServiceImpl({required UserRepository userRepository})
    : _userRepository = userRepository;
  final UserRepository _userRepository;

  @override
  Future<Result<Unit>> login(String email, String password) =>
      _userRepository.login(email, password);

  @override
  Future<Result<Unit>> register(String email, String password) =>
      _userRepository.register(email, password);

  @override
  Future<Result<Unit>> logout() => _userRepository.logout();

  @override
  Future<Result<Unit>> verifyLogin() => _userRepository.verifyLogin();
}
