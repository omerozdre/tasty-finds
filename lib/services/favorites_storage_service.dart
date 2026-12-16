import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasty_finds/models/recipe_model.dart';

class FavoritesStorageService {
  final SharedPreferencesAsync _preferences;

  FavoritesStorageService(this._preferences);

  static const String _favoritesKey = "favorite_recipes";

  Future<void> saveFavorites(List<RecipeModel> recipes) async {
    final _recipes = recipes.map((e) {
      return jsonEncode(e.toJson());
    }).toList();
    await _preferences.setStringList(_favoritesKey, _recipes);
  }

  Future<List<RecipeModel>> loadFavorites() async {
    final savedRecipes = await _preferences.getStringList(_favoritesKey);
    if (savedRecipes != null) {
      return savedRecipes.map((e) {
        final json = jsonDecode(e);
        if (json is! Map<String, dynamic>) {
          throw const FormatException('Invalid saved recipe.');
        }
        return RecipeModel.fromJson(json);
      }).toList();
    }
    return [];
  }
}
