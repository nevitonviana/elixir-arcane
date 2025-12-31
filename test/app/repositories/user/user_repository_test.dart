// test/data/repositories/user_repository_impl_test.dart
import 'package:elixir_arcane/app/core/exceptions/data_exceptions.dart';
import 'package:elixir_arcane/app/core/result.dart';
import 'package:elixir_arcane/app/repositories/user/user_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Mocks
class MockFirebaseAuth extends Mock implements FirebaseAuth {}

class MockUserCredential extends Mock implements UserCredential {}

class MockUser extends Mock implements User {}


void main() {
  late UserRepositoryImpl repository;
  late MockFirebaseAuth mockFirebaseAuth;

  setUp(() {
    mockFirebaseAuth = MockFirebaseAuth();
    repository = UserRepositoryImpl(auth: mockFirebaseAuth);
  });

  group('UserRepositoryImpl - Login', () {
    const testEmail = 'test@example.com';
    const testPassword = 'password123';

    test('should return Success when login succeeds', () async {
      // Arrange
      final mockUserCredential = MockUserCredential();
      when(
        () => mockFirebaseAuth.signInWithEmailAndPassword(
          email: testEmail,
          password: testPassword,
        ),
      ).thenAnswer((_) async => mockUserCredential);

      // Act
      final result = await repository.login(testEmail, testPassword);

      // Assert
      expect(result, isA<Success<Unit>>());
      verify(
        () => mockFirebaseAuth.signInWithEmailAndPassword(
          email: testEmail,
          password: testPassword,
        ),
      ).called(1);
    });

    test(
      'should return Failure with "Usuario não encontrado" when user-not-found',
      () async {
        // Arrange
        when(
          () => mockFirebaseAuth.signInWithEmailAndPassword(
            email: testEmail,
            password: testPassword,
          ),
        ).thenThrow(
          FirebaseAuthException(
            code: 'user-not-found',
            message: 'No user found for that email',
          ),
        );

        // Act
        final result = await repository.login(testEmail, testPassword);

        // Assert
        expect(result, isA<Failure<Unit>>());
        final failure = result as Failure<Unit>;
        expect(failure.exception, isA<DataExceptions>());
        expect(
          (failure.exception as DataExceptions).message,
          'Usuario não encontrado',
        );
      },
    );

    test(
      'should return Failure with "Senha incorreta" when wrong-password',
      () async {
        // Arrange
        when(
          () => mockFirebaseAuth.signInWithEmailAndPassword(
            email: testEmail,
            password: testPassword,
          ),
        ).thenThrow(
          FirebaseAuthException(
            code: 'wrong-password',
            message: 'Wrong password provided',
          ),
        );

        // Act
        final result = await repository.login(testEmail, testPassword);

        // Assert
        expect(result, isA<Failure<Unit>>());
        final failure = result as Failure<Unit>;
        expect(failure.exception, isA<DataExceptions>());
        expect((failure.exception as DataExceptions).message, 'Senha incorreta');
      },
    );

    test(
      'should return Failure with "Erro ao fazer login" for other FirebaseAuthException',
      () async {
        // Arrange
        when(
          () => mockFirebaseAuth.signInWithEmailAndPassword(
            email: testEmail,
            password: testPassword,
          ),
        ).thenThrow(
          FirebaseAuthException(
            code: 'invalid-email',
            message: 'Invalid email format',
          ),
        );

        // Act
        final result = await repository.login(testEmail, testPassword);

        // Assert
        expect(result, isA<Failure<Unit>>());
        final failure = result as Failure<Unit>;
        expect(failure.exception, isA<DataExceptions>());
        expect(
          (failure.exception as DataExceptions).message,
          'Erro ao fazer login',
        );
      },
    );

    test(
      'should return Failure with "Erro ao fazer login" for generic exception',
      () async {
        // Arrange
        when(
          () => mockFirebaseAuth.signInWithEmailAndPassword(
            email: testEmail,
            password: testPassword,
          ),
        ).thenThrow(Exception('Network error'));

        // Act
        final result = await repository.login(testEmail, testPassword);

        // Assert
        expect(result, isA<Failure<Unit>>());
        final failure = result as Failure<Unit>;
        expect(failure.exception, isA<DataExceptions>());
        expect(
          (failure.exception as DataExceptions).message,
          'Erro ao fazer login',
        );
      },
    );
  });

  group('UserRepositoryImpl - Register', () {
    const testEmail = 'newuser@example.com';
    const testPassword = 'password123';

    test('should return Success when registration succeeds', () async {
      // Arrange
      final mockUserCredential = MockUserCredential();
      when(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: testEmail,
          password: testPassword,
        ),
      ).thenAnswer((_) async => mockUserCredential);

      // Act
      final result = await repository.register(testEmail, testPassword);

      // Assert
      expect(result, isA<Success<Unit>>());
      verify(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: testEmail,
          password: testPassword,
        ),
      ).called(1);
    });

    test(
      'should return Failure with "Senha fraca" when weak-password',
      () async {
        // Arrange
        when(
          () => mockFirebaseAuth.createUserWithEmailAndPassword(
            email: testEmail,
            password: testPassword,
          ),
        ).thenThrow(
          FirebaseAuthException(
            code: 'weak-password',
            message: 'Password should be at least 6 characters',
          ),
        );

        // Act
        final result = await repository.register(testEmail, testPassword);

        // Assert
        expect(result, isA<Failure<Unit>>());
        final failure = result as Failure<Unit>;
        expect(failure.exception, isA<DataExceptions>());
        expect((failure.exception as DataExceptions).message, 'Senha fraca');
      },
    );

    test(
      'should return Failure with "Email já em uso" when email-already-in-use',
      () async {
        // Arrange
        when(
          () => mockFirebaseAuth.createUserWithEmailAndPassword(
            email: testEmail,
            password: testPassword,
          ),
        ).thenThrow(
          FirebaseAuthException(
            code: 'email-already-in-use',
            message: 'The email address is already in use',
          ),
        );

        // Act
        final result = await repository.register(testEmail, testPassword);

        // Assert
        expect(result, isA<Failure<Unit>>());
        final failure = result as Failure<Unit>;
        expect(failure.exception, isA<DataExceptions>());
        expect((failure.exception as DataExceptions).message, 'Email já em uso');
      },
    );

    test(
      'should return Failure with "Erro ao cadastrar usuário" for other FirebaseAuthException',
      () async {
        // Arrange
        when(
          () => mockFirebaseAuth.createUserWithEmailAndPassword(
            email: testEmail,
            password: testPassword,
          ),
        ).thenThrow(
          FirebaseAuthException(
            code: 'invalid-email',
            message: 'Invalid email format',
          ),
        );

        // Act
        final result = await repository.register(testEmail, testPassword);

        // Assert
        expect(result, isA<Failure<Unit>>());
        final failure = result as Failure<Unit>;
        expect(failure.exception, isA<DataExceptions>());
        expect(
          (failure.exception as DataExceptions).message,
          'Erro ao cadastrar usuário',
        );
      },
    );
  });

  group('UserRepositoryImpl - Logout', () {
    test('should return Success when logout succeeds', () async {
      // Arrange
      when(() => mockFirebaseAuth.signOut()).thenAnswer((_) async {});

      // Act
      final result = await repository.logout();

      // Assert
      expect(result, isA<Success<Unit>>());
      verify(() => mockFirebaseAuth.signOut()).called(1);
    });

    test(
      'should return Failure with "Erro ao fazer logout" when logout fails',
      () async {
        // Arrange
        when(
          () => mockFirebaseAuth.signOut(),
        ).thenThrow(Exception('Sign out error'));

        // Act
        final result = await repository.logout();

        // Assert
        expect(result, isA<Failure<Unit>>());
        final failure = result as Failure<Unit>;
        expect(failure.exception, isA<DataExceptions>());
        expect(
          (failure.exception as DataExceptions).message,
          'Erro ao fazer logout',
        );
      },
    );
  });

  group('Comprehensive verifyLogin tests', () {
    test('should handle all FirebaseAuthException codes appropriately', () async {
      // Testar diferentes códigos de erro do Firebase
      final testCases = [
        {
          'code': 'user-not-found',
          'expectedMessage': 'Usuario não encontrado',
        },
        {
          'code': 'invalid-user-token',
          'expectedMessage': 'Erro ao fazer login',
        },
        {
          'code': 'user-disabled',
          'expectedMessage': 'Erro ao fazer login',
        },
        {
          'code': 'user-token-expired',
          'expectedMessage': 'Erro ao fazer login',
        },
        {
          'code': 'too-many-requests',
          'expectedMessage': 'Erro ao fazer login',
        },
        {
          'code': 'operation-not-allowed',
          'expectedMessage': 'Erro ao fazer login',
        },
        {
          'code': 'email-already-in-use',
          'expectedMessage': 'Erro ao fazer login',
        },
      ];

      for (final testCase in testCases) {
        // Reset mocks
        final mockUser = MockUser();
        reset(mockFirebaseAuth);

        when(() => mockFirebaseAuth.currentUser).thenReturn(mockUser);
        when(() => mockUser.uid).thenThrow(FirebaseAuthException(
          code: testCase['code']!,
          message: 'Test message',
        ));

        // Act
        final result = await repository.verifyLogin();

        // Assert
        expect(result, isA<Failure<Unit>>());
        final failure = result as Failure<Unit>;
        expect(
          (failure.exception as DataExceptions).message,
          testCase['expectedMessage'],
        );
      }
    });

    test('should handle null currentUser gracefully', () async {
      // Arrange
      when(() => mockFirebaseAuth.currentUser).thenReturn(null);

      // Act
      final result = await repository.verifyLogin();

      // Assert
      expect(result, isA<Failure<Unit>>());
      final failure = result as Failure<Unit>;
      expect((failure.exception as DataExceptions).message, 'Erro ao fazer login');
    });

    test('should succeed when uid access succeeds', () async {
      // Arrange
      final mockUser = MockUser();
      when(() => mockFirebaseAuth.currentUser).thenReturn(mockUser);
      when(() => mockUser.uid).thenReturn('valid-uid-123');

      // Act
      final result = await repository.verifyLogin();

      // Assert
      expect(result, isA<Success<Unit>>());
    });

    test('should handle exception in uid getter', () async {
      // Arrange
      final mockUser = MockUser();
      when(() => mockFirebaseAuth.currentUser).thenReturn(mockUser);
      when(() => mockUser.uid).thenThrow(UnsupportedError('UID not available'));

      // Act
      final result = await repository.verifyLogin();

      // Assert
      expect(result, isA<Failure<Unit>>());
      final failure = result as Failure<Unit>;
      expect((failure.exception as DataExceptions).message, 'Erro ao fazer login');
    });
  });

  group('verifyLogin - State transitions', () {
    test('should reflect current auth state at time of call', () async {
      // Simula mudança de estado durante a execução
      final mockUser = MockUser();
      var callCount = 0;

      when(() => mockFirebaseAuth.currentUser).thenAnswer((_) {
        callCount++;
        return callCount == 1 ? mockUser : null;
      });

      when(() => mockUser.uid).thenReturn('uid123');

      // Primeira chamada: usuário logado
      final result1 = await repository.verifyLogin();
      expect(result1, isA<Success<Unit>>());

      // Segunda chamada: usuário deslogado (currentUser = null)
      final result2 = await repository.verifyLogin();
      expect(result2, isA<Failure<Unit>>());
    });
  });

}
