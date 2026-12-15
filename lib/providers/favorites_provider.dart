import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasty_finds/models/recipe_model.dart';

class FavoritesNotifier extends Notifier<List<RecipeModel>> {
  @override
  List<RecipeModel> build() => [];

  void toggleFavorite(RecipeModel recipe) {
    final isFavorite = state.any((item) => item.id == recipe.id);
    state = isFavorite
        ? state.where((item) => item.id != recipe.id).toList()
        : [...state, recipe];
  }
}

final favoritesProvider =
    NotifierProvider<FavoritesNotifier, List<RecipeModel>>(
      FavoritesNotifier.new,
    );
