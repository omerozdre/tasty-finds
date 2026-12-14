import 'package:tasty_finds/shared/models/recipe_model.dart';

class RecipePage {
  const RecipePage({
    required this.recipes,
    required this.total,
    required this.skip,
    required this.limit,
  });

  final List<RecipeModel> recipes;
  final int total;
  final int skip;
  final int limit;

  factory RecipePage.fromJson(Map<String, dynamic> json) {
    final recipes = json['recipes'];
    final total = json['total'];
    final skip = json['skip'];
    final limit = json['limit'];

    if (recipes is! List || total is! int || skip is! int || limit is! int) {
      throw const FormatException('Missing or invalid recipe page fields.');
    }

    return RecipePage(
      recipes: recipes.map((item) {
        if (item is! Map<String, dynamic>) {
          throw const FormatException('Invalid recipe item.');
        }

        return RecipeModel.fromJson(item);
      }).toList(),
      total: total,
      skip: skip,
      limit: limit,
    );
  }
}
