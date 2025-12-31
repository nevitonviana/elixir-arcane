// ignore_for_file: subtype_of_sealed_class

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

import 'package:elixir_arcane/app/core/exceptions/data_exceptions.dart';
import 'package:elixir_arcane/app/core/result.dart';
import 'package:elixir_arcane/app/models/recipe_model.dart';
import 'package:elixir_arcane/app/repositories/receipt/receipt_repository_impl.dart';

import 'package:elixir_arcane/app/core/helpers/constants.dart';

// Mock para FirebaseStorage
class MockFirebaseStorage extends Mock implements FirebaseStorage {}

class MockStorageReference extends Mock implements Reference {}

// Mocks para quando precisamos simular exceções
class MockFirebaseFirestore extends Mock implements FirebaseFirestore {}

class MockCollectionReference extends Mock
    implements CollectionReference<Map<String, dynamic>> {}

class MockDocumentReference extends Mock
    implements DocumentReference<Map<String, dynamic>> {}

void main() {
  late ReceiptRepositoryImpl repository;
  late FakeFirebaseFirestore fakeFirestore;
  late MockFirebaseStorage mockStorage;

  // Usar a constante real
  const collectionPath = Constants.DRINKSRECEIPTFIREBASE;

  setUp(() {
    fakeFirestore = FakeFirebaseFirestore();
    mockStorage = MockFirebaseStorage();

    repository = ReceiptRepositoryImpl(
      firestore: fakeFirestore,
      storage: mockStorage,
    );
  });

  // Helper function to create a test RecipeModel COM OS CAMPOS CORRETOS
  RecipeModel createTestRecipe({
    String? id,
    String? name,
    List<String>? items,
    String? preparationMethod,
    String? image,
    String? decoration,
  }) {
    return RecipeModel(
      id: id ?? 'test-id-123',
      name: name ?? 'Test Recipe',
      ingredients: items ?? ['Ingredient 1', 'Ingredient 2'],
      preparationMethod: preparationMethod ?? 'Mix everything',
      image: image,
      decoration: decoration,
    );
  }

  group('ReceiptRepositoryImpl - getReceipts', () {
    test(
      'should return Success<List<RecipeModel>> when get succeeds',
      () async {
        // Arrange
        final recipe1 = createTestRecipe(id: '1');
        final recipe2 = createTestRecipe(id: '2', name: 'Test Recipe 2');

        await fakeFirestore
            .collection(collectionPath)
            .doc('1')
            .set(recipe1.toMap());
        await fakeFirestore
            .collection(collectionPath)
            .doc('2')
            .set(recipe2.toMap());

        // Act
        final result = await repository.getReceipts();

        // Assert
        expect(result, isA<Success<List<RecipeModel>>>());

        final success = result as Success<List<RecipeModel>>;
        final recipes = [...success.value]
          ..sort((a, b) => a.name.compareTo(b.name));

        expect(recipes, hasLength(2));
        expect(recipes[0].name, 'Test Recipe');
        expect(recipes[1].name, 'Test Recipe 2');
      },
    );

    test(
      'should return Success with empty list when collection is empty',
      () async {
        // Act
        final result = await repository.getReceipts();

        // Assert
        expect(result, isA<Success<List<RecipeModel>>>());

        final success = result as Success<List<RecipeModel>>;
        expect(success.value, isEmpty);
      },
    );

    test('should handle nullable fields correctly', () async {
      // Arrange - receita com campos nullable vazios
      final recipe = const RecipeModel(
        id: 'test-1',
        name: 'Test Recipe',
        ingredients: ['item1'],
        preparationMethod: null,
        image: null,
        decoration: null,
      );

      await fakeFirestore
          .collection(collectionPath)
          .doc('test-1')
          .set(recipe.toMap());

      // Act
      final result = await repository.getReceipts();

      // Assert
      expect(result, isA<Success<List<RecipeModel>>>());

      final success = result as Success<List<RecipeModel>>;
      expect(success.value, hasLength(1));
      expect(success.value[0].preparationMethod, isNull);
      expect(success.value[0].image, isNull);
      expect(success.value[0].decoration, isNull);
    });
  });

  group('ReceiptRepositoryImpl - addReceipt', () {
    test(
      'should return Success<Unit> when add succeeds without image',
      () async {
        // Arrange
        final recipe = createTestRecipe(image: null);
        final mockStorageRef = MockStorageReference();

        when(() => mockStorage.ref()).thenReturn(mockStorageRef);

        // Act
        final result = await repository.addReceipt(recipe);

        // Assert
        expect(result, isA<Success<Unit>>());

        // Verifica se foi adicionado ao firestore
        final snapshot = await fakeFirestore.collection(collectionPath).get();
        expect(snapshot.docs, hasLength(1));

        final addedData = snapshot.docs.first.data();
        expect(addedData['name'], 'Test Recipe');
        expect(addedData['items'], ['Ingredient 1', 'Ingredient 2']);
        expect(addedData['preparationMethod'], 'Mix everything');
      },
    );

    test('should return Success<Unit> when add succeeds with image', () async {
      // Arrange
      final recipe = createTestRecipe(image: 'images/test.jpg');
      final mockStorageRef = MockStorageReference();
      final mockChildRef = MockStorageReference();

      when(() => mockStorage.ref()).thenReturn(mockStorageRef);
      when(
        () => mockStorageRef.child('images/test.jpg'),
      ).thenReturn(mockChildRef);

      // Act
      final result = await repository.addReceipt(recipe);

      // Assert
      expect(result, isA<Success<Unit>>());

      verify(() => mockStorage.ref()).called(1);
      verify(() => mockStorageRef.child('images/test.jpg')).called(1);

      // Verifique firestore
      final snapshot = await fakeFirestore.collection(collectionPath).get();
      expect(snapshot.docs, hasLength(1));
    });

    test('should handle FirebaseException in addReceipt', () async {
      // Arrange
      final recipe = createTestRecipe();

      // Cria um firestore mock que lança exceção
      final exceptionFirestore = MockFirebaseFirestore();
      final mockCollection = MockCollectionReference();

      when(
        () => exceptionFirestore.collection(collectionPath),
      ).thenReturn(mockCollection);
      when(() => mockCollection.add(any())).thenThrow(
        FirebaseException(
          plugin: 'firestore',
          code: 'permission-denied',
          message: 'Permission denied',
        ),
      );

      final exceptionRepo = ReceiptRepositoryImpl(
        firestore: exceptionFirestore,
        storage: mockStorage,
      );

      // Act
      final result = await exceptionRepo.addReceipt(recipe);

      // Assert
      expect(result, isA<Failure<Unit>>());

      final failure = result as Failure<Unit>;
      expect(failure.exception, isA<DataExceptions>());
      expect((failure.exception as DataExceptions).message, 'Permissão negada');
    });
  });

  group('ReceiptRepositoryImpl - updateReceipt', () {
    test('should return Success<Unit> when update succeeds', () async {
      // Arrange
      final existingRecipe = createTestRecipe(id: 'existing-id');
      await fakeFirestore
          .collection(collectionPath)
          .doc('existing-id')
          .set(existingRecipe.toMap());

      final updatedRecipe = createTestRecipe(
        id: 'existing-id',
        name: 'Updated Recipe',
        items: ['Updated Item 1', 'Updated Item 2'],
      );

      // Act
      final result = await repository.updateReceipt(updatedRecipe);

      // Assert
      expect(result, isA<Success<Unit>>());

      // Verifique se foi atualizado
      final snapshot = await fakeFirestore
          .collection(collectionPath)
          .doc('existing-id')
          .get();
      expect(snapshot.exists, isTrue);

      final data = snapshot.data();
      expect(data, isNotNull);
      expect(data!['name'], 'Updated Recipe');
      expect(data['items'], ['Updated Item 1', 'Updated Item 2']);
    });

    test('should handle update with decoration field', () async {
      // Arrange
      final recipe = createTestRecipe(id: 'test-id', decoration: null);
      await fakeFirestore
          .collection(collectionPath)
          .doc('test-id')
          .set(recipe.toMap());

      final updatedRecipe = createTestRecipe(
        id: 'test-id',
        name: 'Updated Name',
        decoration: 'New Decoration',
      );

      // Act
      final result = await repository.updateReceipt(updatedRecipe);

      // Assert
      expect(result, isA<Success<Unit>>());

      final snapshot = await fakeFirestore
          .collection(collectionPath)
          .doc('test-id')
          .get();
      final data = snapshot.data();
      expect(data!['decoration'], 'New Decoration');
    });
  });

  group('ReceiptRepositoryImpl - deleteReceipt', () {
    test(
      'should return Success<Unit> when delete succeeds with image',
      () async {
        // Arrange
        final recipe = createTestRecipe(
          id: 'to-delete',
          image: 'images/to-delete.jpg',
        );

        await fakeFirestore
            .collection(collectionPath)
            .doc('to-delete')
            .set(recipe.toMap());

        final mockStorageRef = MockStorageReference();
        final mockChildRef = MockStorageReference();

        when(() => mockStorage.ref()).thenReturn(mockStorageRef);
        when(
          () => mockStorageRef.child('images/to-delete.jpg'),
        ).thenReturn(mockChildRef);
        when(() => mockChildRef.delete()).thenAnswer((_) async {});

        // Act
        final result = await repository.deleteReceipt(recipe);

        // Assert
        expect(result, isA<Success<Unit>>());

        // Verifique se foi deletado do firestore
        final snapshot = await fakeFirestore
            .collection(collectionPath)
            .doc('to-delete')
            .get();
        expect(snapshot.exists, isFalse);

        verify(() => mockChildRef.delete()).called(1);
      },
    );

    test(
      'should return Success<Unit> when delete succeeds without image',
      () async {
        // Arrange
        final recipe = createTestRecipe(id: 'to-delete', image: null);

        await fakeFirestore
            .collection(collectionPath)
            .doc('to-delete')
            .set(recipe.toMap());

        // Act
        final result = await repository.deleteReceipt(recipe);

        // Assert
        expect(result, isA<Success<Unit>>());

        // Não deve chamar storage quando image é null
        verifyNever(() => mockStorage.ref());

        // Verifique se foi deletado
        final snapshot = await fakeFirestore
            .collection(collectionPath)
            .doc('to-delete')
            .get();
        expect(snapshot.exists, isFalse);
      },
    );
  });

  group('Edge Cases', () {
    test('should handle recipe with empty items list', () async {
      // Arrange
      final recipe = const RecipeModel(
        id: 'empty-items',
        name: 'Empty Items Recipe',
        ingredients: [], // Lista vazia
        preparationMethod: null,
        image: null,
        decoration: null,
      );

      await fakeFirestore
          .collection(collectionPath)
          .doc('empty-items')
          .set(recipe.toMap());

      // Act
      final result = await repository.getReceipts();

      // Assert
      expect(result, isA<Success<List<RecipeModel>>>());

      final success = result as Success<List<RecipeModel>>;
      expect(success.value[0].ingredients, isEmpty);
    });

    test('should handle recipe with special characters in name', () async {
      // Arrange
      final recipe = const RecipeModel(
        id: 'special-chars',
        name: 'Receita com Ç e Á é ã',
        ingredients: ['item1'],
        preparationMethod: 'Método especial',
        image: null,
        decoration: null,
      );

      await fakeFirestore
          .collection(collectionPath)
          .doc('special-chars')
          .set(recipe.toMap());

      // Act
      final result = await repository.getReceipts();

      // Assert
      expect(result, isA<Success<List<RecipeModel>>>());

      final success = result as Success<List<RecipeModel>>;
      expect(success.value[0].name, 'Receita com Ç e Á é ã');
    });
  });
}
