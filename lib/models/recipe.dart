class Recipe {
  final int? id;
  final String name;
  final String ingredients;
  final String imagePath;

  Recipe({
    this.id,
    required this.name,
    required this.ingredients,
    required this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'ingredients': ingredients,
      'imagePath': imagePath,
    };
  }

  factory Recipe.fromMap(Map<String, dynamic> map) {
    return Recipe(
      id: map['id'],
      name: map['name'],
      ingredients: map['ingredients'],
      imagePath: map['imagePath'],
    );
  }
}
