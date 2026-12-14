class RecipeModel {
  final int id;
  final String name;
  final int prepTimeMinutes;
  final int cookTimeMinutes;
  final String difficulty;
  final String cuisine;
  final int caloriesPerServing;
  final String image;
  final double rating;

  const RecipeModel({
    required this.id,
    required this.name,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
    required this.difficulty,
    required this.cuisine,
    required this.caloriesPerServing,
    required this.image,
    required this.rating,
  });

  int get totalTimeMinutes => prepTimeMinutes + cookTimeMinutes;

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];
    final prepTimeMinutes = json['prepTimeMinutes'];
    final cookTimeMinutes = json['cookTimeMinutes'];
    final difficulty = json['difficulty'];
    final cuisine = json['cuisine'];
    final caloriesPerServing = json['caloriesPerServing'];
    final image = json['image'];
    final rating = json['rating'];

    if (id is! int ||
        name is! String ||
        prepTimeMinutes is! int ||
        cookTimeMinutes is! int ||
        difficulty is! String ||
        cuisine is! String ||
        caloriesPerServing is! int ||
        image is! String ||
        rating is! num) {
      throw const FormatException('Missing or invalid required recipe fields.');
    }

    return RecipeModel(
      id: id,
      name: name,
      prepTimeMinutes: prepTimeMinutes,
      cookTimeMinutes: cookTimeMinutes,
      difficulty: difficulty,
      cuisine: cuisine,
      caloriesPerServing: caloriesPerServing,
      image: image,
      rating: rating.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['prepTimeMinutes'] = prepTimeMinutes;
    data['cookTimeMinutes'] = cookTimeMinutes;
    data['difficulty'] = difficulty;
    data['cuisine'] = cuisine;
    data['caloriesPerServing'] = caloriesPerServing;
    data['image'] = image;
    data['rating'] = rating;
    return data;
  }

  void operator [](other) {}
}
