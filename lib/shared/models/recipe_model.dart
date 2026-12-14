class RecipeModel {
  final int id;
  final String name;
  final String image;
  final int prepTimeMinutes;
  final int cookTimeMinutes;
  final String difficulty;

  const RecipeModel({
    required this.id,
    required this.name,
    required this.image,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
    required this.difficulty,
  });

  int get totalTimeMinutes => prepTimeMinutes + cookTimeMinutes;

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];
    final image = json['image'];
    final prepTimeMinutes = json['prepTimeMinutes'];
    final cookTimeMinutes = json['cookTimeMinutes'];
    final difficulty = json['difficulty'];

    if (id is! int ||
        name is! String ||
        image is! String ||
        prepTimeMinutes is! int ||
        cookTimeMinutes is! int ||
        difficulty is! String) {
      throw const FormatException('Missing or invalid required recipe fields.');
    }

    return RecipeModel(
      id: id,
      name: name,
      image: image,
      prepTimeMinutes: prepTimeMinutes,
      cookTimeMinutes: cookTimeMinutes,
      difficulty: difficulty,
    );
  }
}
