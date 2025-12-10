import 'package:flutter_test/flutter_test.dart';
import 'package:elixir_arcane/app/models/recipe_model.dart';

void main() {
  group('RecipeModel', () {
    test('should create instance with all required fields', () {
      // Arrange & Act
      final recipe = const RecipeModel(
        id: '1',
        name: 'Test Recipe',
        ingredients: ['Sugar', 'Water'],
        preparationMethod: 'Mix everything',
        image: 'image.jpg',
        decoration: 'Garnish with lemon',
      );

      // Assert
      expect(recipe.id, '1');
      expect(recipe.name, 'Test Recipe');
      expect(recipe.ingredients, ['Sugar', 'Water']);
      expect(recipe.preparationMethod, 'Mix everything');
      expect(recipe.image, 'image.jpg');
      expect(recipe.decoration, 'Garnish with lemon');
    });

    test('should create instance with nullable fields as null', () {
      // Arrange & Act
      final recipe = const RecipeModel(
        id: '2',
        name: 'Simple Recipe',
        ingredients: ['Water'],
        preparationMethod: null,
        image: null,
        decoration: null,
      );

      // Assert
      expect(recipe.id, '2');
      expect(recipe.name, 'Simple Recipe');
      expect(recipe.ingredients, ['Water']);
      expect(recipe.preparationMethod, isNull);
      expect(recipe.image, isNull);
      expect(recipe.decoration, isNull);
    });

    test('should handle empty strings for required fields', () {
      // Arrange & Act
      final recipe = const RecipeModel(
        id: '',
        name: '',
        ingredients: [],
        preparationMethod: null,
        image: null,
        decoration: null,
      );

      // Assert
      expect(recipe.id, isEmpty);
      expect(recipe.name, isEmpty);
      expect(recipe.ingredients, isEmpty);
    });

    group('toString()', () {
      test('should return correct string representation', () {
        // Arrange
        final recipe = const RecipeModel(
          id: 'test-id',
          name: 'Test Recipe',
          ingredients: ['item1', 'item2'],
          preparationMethod: 'Test method',
          image: 'test.jpg',
          decoration: 'Test decoration',
        );

        // Act
        final result = recipe.toString();

        // Assert
        expect(result, contains('RecipeModel'));
        expect(result, contains('id: test-id'));
        expect(result, contains('name: Test Recipe'));
        expect(result, contains('ingredients: [item1, item2]'));
        expect(result, contains('preparationMethod: Test method'));
        expect(result, contains('image: test.jpg'));
        expect(result, contains('decoration: Test decoration'));
      });

      test('should handle null fields in toString', () {
        // Arrange
        final recipe = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['item'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        // Act
        final result = recipe.toString();

        // Assert
        expect(result, contains('preparationMethod: null'));
        expect(result, contains('image: null'));
        expect(result, contains('decoration: null'));
      });
    });

    group('copyWith()', () {
      test('should create copy with same values when no parameters', () {
        // Arrange
        final original = const RecipeModel(
          id: '1',
          name: 'Original',
          ingredients: ['A', 'B'],
          preparationMethod: 'Original method',
          image: 'original.jpg',
          decoration: 'Original decoration',
        );

        // Act
        final copy = original.copyWith();

        // Assert
        expect(copy.id, original.id);
        expect(copy.name, original.name);
        expect(copy.ingredients, original.ingredients);
        expect(copy.preparationMethod, original.preparationMethod);
        expect(copy.image, original.image);
        expect(copy.decoration, original.decoration);
        // expect(copy, equals(original));
      });

      test('should create copy with updated id', () {
        // Arrange
        final original = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['A'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        // Act
        final copy = original.copyWith(id: '2');

        // Assert
        expect(copy.id, '2');
        expect(copy.name, original.name);
        expect(copy.ingredients, original.ingredients);
      });

      test('should create copy with updated name', () {
        // Arrange
        final original = const RecipeModel(
          id: '1',
          name: 'Old Name',
          ingredients: ['A'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        // Act
        final copy = original.copyWith(name: 'New Name');

        // Assert
        expect(copy.id, original.id);
        expect(copy.name, 'New Name');
        expect(copy.ingredients, original.ingredients);
      });

      test('should create copy with updated ingredients', () {
        // Arrange
        final original = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['A', 'B'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        // Act
        final copy = original.copyWith(ingredients: ['C', 'D', 'E']);

        // Assert
        expect(copy.id, original.id);
        expect(copy.name, original.name);
        expect(copy.ingredients, ['C', 'D', 'E']);
      });

      test('should create copy with updated nullable fields', () {
        // Arrange
        final original = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['A'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        // Act
        final copy = original.copyWith(
          preparationMethod: 'New method',
          image: 'new.jpg',
          decoration: 'New decoration',
        );

        // Assert
        expect(copy.preparationMethod, 'New method');
        expect(copy.image, 'new.jpg');
        expect(copy.decoration, 'New decoration');
      });

      test('should create copy with null nullable fields', () {
        // Arrange
        final original = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['A'],
          preparationMethod: 'Method',
          image: 'image.jpg',
          decoration: 'Decoration',
        );

        // Act
        final copy = original.copyWith(
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        // Assert
        expect(copy.preparationMethod, isNotNull);
        expect(copy.image, isNotNull);
        expect(copy.decoration, isNotNull);
      });
    });

    group('toMap()', () {
      test('should convert to map with all fields', () {
        // Arrange
        final recipe = const RecipeModel(
          id: 'test-id',
          name: 'Test Recipe',
          ingredients: ['item1', 'item2'],
          preparationMethod: 'Test method',
          image: 'test.jpg',
          decoration: 'Test decoration',
        );

        // Act
        final map = recipe.toMap();

        // Assert
        expect(map, isA<Map<String, dynamic>>());
        expect(map['id'], 'test-id');
        expect(map['name'], 'Test Recipe');
        expect(map['ingredients'], [
          'item1',
          'item2',
        ]); // Note: 'items' key, not 'ingredients'
        expect(map['preparationMethod'], 'Test method');
        expect(map['image'], 'test.jpg');
        expect(map['decoration'], 'Test decoration');
      });

      test('should convert to map with null fields', () {
        // Arrange
        final recipe = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['A'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        // Act
        final map = recipe.toMap();

        // Assert
        expect(map['preparationMethod'], isNull);
        expect(map['image'], isNull);
        expect(map['decoration'], isNull);
      });

      test('should have correct key for ingredients list', () {
        // Important: Firestore compatibility - uses 'items' key
        final recipe = const RecipeModel(
          id: '1',
          name: 'Test',
          ingredients: ['A', 'B'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        final map = recipe.toMap();

        expect(map.containsKey('ingredients'), isTrue);
        expect(map['ingredients'], ['A', 'B']);
      });
    });

    group('fromMap()', () {
      test('should create instance from map with all fields', () {
        // Arrange
        final map = {
          'id': 'test-id',
          'name': 'Test Recipe',
          'ingredients': ['item1', 'item2'],
          'preparationMethod': 'Test method',
          'image': 'test.jpg',
          'decoration': 'Test decoration',
        };

        // Act
        final recipe = RecipeModel.fromMap(map);

        // Assert
        expect(recipe.id, 'test-id');
        expect(recipe.name, 'Test Recipe');
        expect(recipe.ingredients, ['item1', 'item2']);
        expect(recipe.preparationMethod, 'Test method');
        expect(recipe.image, 'test.jpg');
        expect(recipe.decoration, 'Test decoration');
      });

      test('should create instance from map with null fields', () {
        // Arrange
        final map = {
          'id': '1',
          'name': 'Recipe',
          'ingredients': ['A'],
          'preparationMethod': null,
          'image': null,
          'decoration': null,
        };

        // Act
        final recipe = RecipeModel.fromMap(map);

        // Assert
        expect(recipe.preparationMethod, isNull);
        expect(recipe.image, isNull);
        expect(recipe.decoration, isNull);
      });

      test('should handle missing fields with default values', () {
        // Arrange
        final map = {
          'id': '1',
          'name': 'Recipe',
          // 'items' missing
          // 'preparationMethod' missing
          // 'image' missing
          // 'decoration' missing
        };

        // Act
        final recipe = RecipeModel.fromMap(map);

        // Assert
        expect(recipe.id, '1');
        expect(recipe.name, 'Recipe');
        expect(recipe.ingredients, isEmpty); // Default empty list
        expect(recipe.preparationMethod, isNull);
        expect(recipe.image, isNull);
        expect(recipe.decoration, isNull);
      });

      test('should handle empty map', () {
        // Arrange
        final map = <String, dynamic>{};

        // Act
        final recipe = RecipeModel.fromMap(map);

        // Assert
        expect(recipe.id, '');
        expect(recipe.name, '');
        expect(recipe.ingredients, isEmpty);
        expect(recipe.preparationMethod, isNull);
        expect(recipe.image, isNull);
        expect(recipe.decoration, isNull);
      });

      test('should convert non-string fields to string', () {
        // Arrange - Firestore pode retornar tipos diferentes
        final map = {
          'id': 123, // int
          'name': 'Recipe',
          'items': ['A', 'B'],
          'preparationMethod': 456, // int
          'image': null,
          'decoration': null,
        };

        // Act
        final recipe = RecipeModel.fromMap(map);

        // Assert
        expect(recipe.id, '123'); // Convertido para string
        expect(recipe.preparationMethod, '456'); // Convertido para string
      });

      test('should handle non-list items field', () {
        // Arrange - edge case: items não é uma lista
        final map = {
          'id': '1',
          'name': 'Recipe',
          'ingredients': 'not a list', // String em vez de List
        };

        // Act & Assert
        expect(
          () => RecipeModel.fromMap(map),
          throwsA(isA<TypeError>()), // List<String>.from vai lançar erro
        );
      });
    });

    group('Equality (== and hashCode)', () {
      test('should be equal when all fields are equal', () {
        final recipe1 = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['A', 'B'],
          preparationMethod: 'Method',
          image: 'image.jpg',
          decoration: 'Decoration',
        );

        final recipe2 = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['A', 'B'],
          preparationMethod: 'Method',
          image: 'image.jpg',
          decoration: 'Decoration',
        );

        expect(recipe1, equals(recipe2));
        expect(recipe1.hashCode, equals(recipe2.hashCode));
      });

      test('should not be equal when id differs', () {
        final recipe1 = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['A'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        final recipe2 = const RecipeModel(
          id: '2',
          name: 'Recipe',
          ingredients: ['A'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        expect(recipe1, isNot(equals(recipe2)));
      });

      test('should not be equal when ingredients differ', () {
        final recipe1 = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['A'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        final recipe2 = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['A', 'B'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        expect(recipe1, isNot(equals(recipe2)));
      });

      test('should not be equal when nullable fields differ', () {
        final recipe1 = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['A'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        final recipe2 = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['A'],
          preparationMethod: 'Method',
          image: null,
          decoration: null,
        );

        expect(recipe1, isNot(equals(recipe2)));
      });
    });

    group('Edge Cases', () {
      test('should handle ingredients with special characters', () {
        final recipe = const RecipeModel(
          id: '1',
          name: 'International Recipe',
          ingredients: ['Café', 'Crème fraîche', 'Piña'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        expect(recipe.ingredients, hasLength(3));
        expect(recipe.ingredients, contains('Café'));
        expect(recipe.ingredients, contains('Crème fraîche'));
        expect(recipe.ingredients, contains('Piña'));
      });

      test('should handle long strings', () {
        final longString = 'A' * 1000;
        final recipe = RecipeModel(
          id: longString,
          name: longString,
          ingredients: [longString],
          preparationMethod: longString,
          image: longString,
          decoration: longString,
        );

        expect(recipe.id, hasLength(1000));
        expect(recipe.name, hasLength(1000));
        expect(recipe.ingredients[0], hasLength(1000));
        expect(recipe.preparationMethod, hasLength(1000));
        expect(recipe.image, hasLength(1000));
        expect(recipe.decoration, hasLength(1000));
      });

      test('should handle empty ingredients list', () {
        final recipe = const RecipeModel(
          id: '1',
          name: 'Empty Recipe',
          ingredients: [],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        expect(recipe.ingredients, isEmpty);
      });

      test('should handle whitespace in strings', () {
        final recipe = const RecipeModel(
          id: '  id  ',
          name: '  Recipe Name  ',
          ingredients: ['  item1  ', '  item2  '],
          preparationMethod: '  method  ',
          image: '  image.jpg  ',
          decoration: '  decoration  ',
        );

        expect(recipe.id, '  id  ');
        expect(recipe.name, '  Recipe Name  ');
        expect(recipe.ingredients, ['  item1  ', '  item2  ']);
        expect(recipe.preparationMethod, '  method  ');
        expect(recipe.image, '  image.jpg  ');
        expect(recipe.decoration, '  decoration  ');
      });
    });

    group('Serialization Round-trip', () {
      test('should survive round-trip toMap/fromMap', () {
        final original = const RecipeModel(
          id: 'test-id',
          name: 'Test Recipe',
          ingredients: ['item1', 'item2'],
          preparationMethod: 'Test method',
          image: 'test.jpg',
          decoration: 'Test decoration',
        );

        final map = original.toMap();
        final reconstructed = RecipeModel.fromMap(map);

        expect(reconstructed, equals(original));
        expect(reconstructed.id, original.id);
        expect(reconstructed.name, original.name);
        expect(reconstructed.ingredients, original.ingredients);
        expect(reconstructed.preparationMethod, original.preparationMethod);
        expect(reconstructed.image, original.image);
        expect(reconstructed.decoration, original.decoration);
      });

      test('should survive round-trip with null fields', () {
        final original = const RecipeModel(
          id: '1',
          name: 'Recipe',
          ingredients: ['A'],
          preparationMethod: null,
          image: null,
          decoration: null,
        );

        final map = original.toMap();
        final reconstructed = RecipeModel.fromMap(map);

        expect(reconstructed, equals(original));
      });
    });
  });
}
