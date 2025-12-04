class RecipeModel {
  final String id;
  final String name;
  final List<String> items;
  final String? preparationMethod;
  final String? image;
  final String? decoration;


  const RecipeModel({
    required this.id,
    required this.name,
    required this.items,
    this.preparationMethod,
    this.image,
    this.decoration,
  });

  @override
  String toString() {
    return 'RecipeModel{'
        ' id: $id,' ' name: $name,' ' items: $items,' ' preparationMethod: $preparationMethod,' ' image: $image,' ' decoration: $decoration,' '}';
  }

  RecipeModel copyWith({
    String? id,
    String? name,
    List<String>? items,
    String? preparationMethod,
    String? image,
    String? decoration,
  }) {
    return RecipeModel(
      id: id ?? this.id,
      name: name ?? this.name,
      items: items ?? this.items,
      preparationMethod: preparationMethod ?? this.preparationMethod,
      image: image ?? this.image,
      decoration: decoration ?? this.decoration,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'items': items,
      'preparationMethod': preparationMethod,
      'image': image,
      'decoration': decoration,
    };
  }

  factory RecipeModel.fromMap(Map<String, dynamic> map) {
    return RecipeModel(
      id: map['id']?.toString() ?? '',
      name: map['name']?.toString() ?? '',
      items: List<String>.from(map['items'] ?? []),
      preparationMethod: map['preparationMethod']?.toString(),
      image: map['image']?.toString(),
      decoration: map['decoration']?.toString(),
    );
  }
}