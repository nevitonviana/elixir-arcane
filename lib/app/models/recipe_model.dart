class RecipeModel {
  factory RecipeModel.fromMap(Map<String, dynamic> map) {
    return RecipeModel(
      id: map['id']?.toString() ?? '',
      name: map['name']?.toString() ?? '',
      ingredients: List<String>.from(map['ingredients'] ?? []),
      preparationMethod: map['preparationMethod']?.toString(),
      image: map['image']?.toString(),
      decoration: map['decoration']?.toString(),
    );
  }

  const RecipeModel({
    required this.id,
    required this.name,
    required this.ingredients,
    this.preparationMethod,
    this.image,
    this.decoration,
  });

  final String id;
  final String name;
  final List<String> ingredients;
  final String? preparationMethod;
  final dynamic image;
  final String? decoration;

  @override
  String toString() {
    return 'RecipeModel{'
        ' id: $id,'
        ' name: $name,'
        ' ingredients: $ingredients,'
        ' preparationMethod: $preparationMethod,'
        ' image: $image,'
        ' decoration: $decoration,'
        '}';
  }

  RecipeModel copyWith({
    String? id,
    String? name,
    List<String>? ingredients,
    String? preparationMethod,
    dynamic image,
    String? decoration,
  }) {
    return RecipeModel(
      id: id ?? this.id,
      name: name ?? this.name,
      ingredients: ingredients ?? this.ingredients,
      preparationMethod: preparationMethod ?? this.preparationMethod,
      image: image ?? this.image,
      decoration: decoration ?? this.decoration,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'ingredients': ingredients,
      'preparationMethod': preparationMethod,
      'image': image,
      'decoration': decoration,
    };
  }
}
