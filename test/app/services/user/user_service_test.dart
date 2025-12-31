import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:elixir_arcane/app/core/result.dart';
import 'package:elixir_arcane/app/core/exceptions/data_exceptions.dart';
import 'package:elixir_arcane/app/repositories/user/user_repository.dart';
import 'package:elixir_arcane/app/services/user/user_service_impl.dart';

// Mock do UserRepository
class MockUserRepository extends Mock implements UserRepository {}

void main() {
  late UserServiceImpl userService;
  late MockUserRepository mockUserRepository;

  setUp(() {
    mockUserRepository = MockUserRepository();
    userService = UserServiceImpl(userRepository: mockUserRepository);
  });

  group('UserServiceImpl - Login', () {
    const testEmail = 'test@example.com';
    const testPassword = 'password123';

    test(
      'should delegate login call to repository and return Success',
      () async {
        // Arrange
        final expectedResult = const Success<Unit>(Unit());
        when(
          () => mockUserRepository.login(testEmail, testPassword),
        ).thenAnswer((_) async => expectedResult);

        // Act
        final result = await userService.login(testEmail, testPassword);

        // Assert
        expect(result, equals(expectedResult));
        verify(
          () => mockUserRepository.login(testEmail, testPassword),
        ).called(1);
        verifyNoMoreInteractions(mockUserRepository);
      },
    );

    test(
      'should delegate login call to repository and return Failure',
      () async {
        // Arrange
        final expectedResult = Failure<Unit>(
          DataExceptions(message: 'Login failed'),
        );
        when(
          () => mockUserRepository.login(testEmail, testPassword),
        ).thenAnswer((_) async => expectedResult);

        // Act
        final result = await userService.login(testEmail, testPassword);

        // Assert
        expect(result, equals(expectedResult));
        expect(result, isA<Failure<Unit>>());
        verify(
          () => mockUserRepository.login(testEmail, testPassword),
        ).called(1);
      },
    );

    test('should pass correct parameters to repository', () async {
      // Arrange
      const email = 'user@test.com';
      const password = 'test123';
      when(
        () => mockUserRepository.login(email, password),
      ).thenAnswer((_) async => const Success<Unit>(Unit()));

      // Act
      await userService.login(email, password);

      // Assert
      verify(() => mockUserRepository.login(email, password)).called(1);
    });
  });

  group('UserServiceImpl - Register', () {
    const testEmail = 'newuser@example.com';
    const testPassword = 'password123';

    test(
      'should delegate register call to repository and return Success',
      () async {
        // Arrange
        final expectedResult = const Success<Unit>(Unit());
        when(
          () => mockUserRepository.register(testEmail, testPassword),
        ).thenAnswer((_) async => expectedResult);

        // Act
        final result = await userService.register(testEmail, testPassword);

        // Assert
        expect(result, equals(expectedResult));
        verify(
          () => mockUserRepository.register(testEmail, testPassword),
        ).called(1);
      },
    );

    test(
      'should delegate register call to repository and return Failure',
      () async {
        // Arrange
        final expectedResult = Failure<Unit>(
          DataExceptions(message: 'Email already in use'),
        );
        when(
          () => mockUserRepository.register(testEmail, testPassword),
        ).thenAnswer((_) async => expectedResult);

        // Act
        final result = await userService.register(testEmail, testPassword);

        // Assert
        expect(result, equals(expectedResult));
        expect(result, isA<Failure<Unit>>());
        verify(
          () => mockUserRepository.register(testEmail, testPassword),
        ).called(1);
      },
    );
  });

  group('UserServiceImpl - Logout', () {
    test(
      'should delegate logout call to repository and return Success',
      () async {
        // Arrange
        final expectedResult = const Success<Unit>(Unit());
        when(
          () => mockUserRepository.logout(),
        ).thenAnswer((_) async => expectedResult);

        // Act
        final result = await userService.logout();

        // Assert
        expect(result, equals(expectedResult));
        verify(() => mockUserRepository.logout()).called(1);
      },
    );

    test(
      'should delegate logout call to repository and return Failure',
      () async {
        // Arrange
        final expectedResult = Failure<Unit>(
          DataExceptions(message: 'Logout failed'),
        );
        when(
          () => mockUserRepository.logout(),
        ).thenAnswer((_) async => expectedResult);

        // Act
        final result = await userService.logout();

        // Assert
        expect(result, equals(expectedResult));
        expect(result, isA<Failure<Unit>>());
        verify(() => mockUserRepository.logout()).called(1);
      },
    );
  });

  group('UserServiceImpl - Edge Cases', () {
    test('should handle empty email and password', () async {
      // Arrange
      const emptyEmail = '';
      const emptyPassword = '';
      final expectedResult = const Success<Unit>(Unit());
      when(
        () => mockUserRepository.login(emptyEmail, emptyPassword),
      ).thenAnswer((_) async => expectedResult);

      // Act
      final result = await userService.login(emptyEmail, emptyPassword);

      // Assert
      expect(result, equals(expectedResult));
      verify(
        () => mockUserRepository.login(emptyEmail, emptyPassword),
      ).called(1);
    });

    test('should handle special characters in email', () async {
      // Arrange
      const emailWithSpecialChars = 'test+special@example.com';
      const password = 'password123';
      final expectedResult = const Success<Unit>(Unit());
      when(
        () => mockUserRepository.login(emailWithSpecialChars, password),
      ).thenAnswer((_) async => expectedResult);

      // Act
      final result = await userService.login(emailWithSpecialChars, password);

      // Assert
      expect(result, equals(expectedResult));
      verify(
        () => mockUserRepository.login(emailWithSpecialChars, password),
      ).called(1);
    });

    test('should handle long passwords', () async {
      // Arrange
      const email = 'test@example.com';
      final longPassword = List.filled(100, 'a').join();
      // Password com 100 caracteres
      final expectedResult = const Success<Unit>(Unit());
      when(
        () => mockUserRepository.login(email, longPassword),
      ).thenAnswer((_) async => expectedResult);

      // Act
      final result = await userService.login(email, longPassword);

      // Assert
      expect(result, equals(expectedResult));
      verify(() => mockUserRepository.login(email, longPassword)).called(1);
    });
  });

  group('UserServiceImpl - Integration Style Tests', () {
    test('should complete login before starting logout', () async {
      // Arrange
      const email = 'test@example.com';
      const password = 'password123';

      var loginCalled = false;
      var logoutCalled = false;

      when(() => mockUserRepository.login(email, password)).thenAnswer((
        _,
      ) async {
        loginCalled = true;
        return const Success<Unit>(Unit());
      });

      when(() => mockUserRepository.logout()).thenAnswer((_) async {
        logoutCalled = true;
        return const Success<Unit>(Unit());
      });

      // Act
      await userService.login(email, password);
      await userService.logout();

      // Assert
      expect(loginCalled, true);
      expect(logoutCalled, true);
      verify(() => mockUserRepository.login(email, password)).called(1);
      verify(() => mockUserRepository.logout()).called(1);
    });

    test('should not call logout if login fails', () async {
      // Arrange
      const email = 'test@example.com';
      const password = 'password123';

      var logoutCalled = false;

      when(() => mockUserRepository.login(email, password)).thenAnswer(
        (_) async => Failure<Unit>(DataExceptions(message: 'Login failed')),
      );

      when(() => mockUserRepository.logout()).thenAnswer((_) async {
        logoutCalled = true;
        return const Success<Unit>(Unit());
      });

      // Act
      final loginResult = await userService.login(email, password);
      // Não chama logout porque login falhou

      // Assert
      expect(loginResult, isA<Failure<Unit>>());
      expect(logoutCalled, false);
      verifyNever(() => mockUserRepository.logout());
    });
  });

  group('', () {
    test('verifyLogin should call repository and return its result', () async {
      // 1. Arrange (Preparar)
      final expectedResult =  const Success<Unit>(Unit());

      when(() => mockUserRepository.verifyLogin())
          .thenAnswer((_) async => expectedResult);

      // 2. Act (Agir)
      final result = await userService.verifyLogin();

      // 3. Assert (Verificar)
      expect(result, expectedResult);
      verify(() => mockUserRepository.verifyLogin()).called(1);
    });

    test('verifyLogin should work when repository returns failure', () async {
      // 1. Arrange
      final expectedFailure = Failure<Unit>(Exception('User not found'));

      when(() => mockUserRepository.verifyLogin())
          .thenAnswer((_) async => expectedFailure);

      // 2. Act
      final result = await userService.verifyLogin();

      // 3. Assert
      expect(result, expectedFailure);
      verify(() => mockUserRepository.verifyLogin()).called(1);
    });
  },);

}
