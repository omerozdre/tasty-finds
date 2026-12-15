class RecipeModel {
  final int id;
  final String name;
  final String image;
  final int prepTimeMinutes;
  final int cookTimeMinutes;
  final String difficulty;
  final String cuisine;
  final int caloriesPerServing;
  final double rating;
  final List<String> ingredients;
  final List<String> instructions;

  const RecipeModel({
    required this.id,
    required this.name,
    required this.image,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
    required this.difficulty,
    required this.cuisine,
    required this.caloriesPerServing,
    required this.rating,
    required this.ingredients,
    required this.instructions,
  });

  int get totalTimeMinutes => prepTimeMinutes + cookTimeMinutes;

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];
    final image = json['image'];
    final prepTimeMinutes = json['prepTimeMinutes'];
    final cookTimeMinutes = json['cookTimeMinutes'];
    final difficulty = json['difficulty'];
    final cuisine = json['cuisine'];
    final caloriesPerServing = json['caloriesPerServing'];
    final rating = json['rating'];
    final ingredients = json['ingredients'];
    final instructions = json['instructions'];

    if (id is! int ||
        name is! String ||
        image is! String ||
        prepTimeMinutes is! int ||
        cookTimeMinutes is! int ||
        difficulty is! String ||
        cuisine is! String ||
        caloriesPerServing is! int ||
        rating is! num ||
        ingredients is! List ||
        instructions is! List) {
      throw const FormatException('Missing or invalid required recipe fields.');
    }

    if (ingredients.any((item) => item is! String) ||
        instructions.any((item) => item is! String)) {
      throw const FormatException('Invalid recipe ingredients or instructions.');
    }

    return RecipeModel(
      id: id,
      name: name,
      image: image,
      prepTimeMinutes: prepTimeMinutes,
      cookTimeMinutes: cookTimeMinutes,
      difficulty: difficulty,
      cuisine: cuisine,
      caloriesPerServing: caloriesPerServing,
      rating: rating.toDouble(),
      ingredients: List<String>.from(ingredients),
      instructions: List<String>.from(instructions),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image': image,
      'prepTimeMinutes': prepTimeMinutes,
      'cookTimeMinutes': cookTimeMinutes,
      'difficulty': difficulty,
      'cuisine': cuisine,
      'caloriesPerServing': caloriesPerServing,
      'rating': rating,
      'ingredients': ingredients,
      'instructions': instructions,
    };
  }
}
