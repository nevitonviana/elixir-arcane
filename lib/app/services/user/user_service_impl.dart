import '../../core/result.dart';
import '../../repositories/user/user_repository.dart';
import 'user_service.dart';

class UserServiceImpl implements UserService {
  final UserRepository _userRepository;

  UserServiceImpl({required UserRepository userRepository})
    : _userRepository = userRepository;

  @override
  Future<Result<Unit>> login(String email, String password) =>
      _userRepository.login(email, password);

  @override
  Future<Result<Unit>> register(String email, String password) =>
      _userRepository.register(email, password);

  @override
  Future<Result<Unit>> logout() => _userRepository.logout();
}
