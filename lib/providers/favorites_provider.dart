import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasty_finds/models/recipe_model.dart';
import 'package:tasty_finds/services/favorites_storage_service.dart';

class FavoritesNotifier extends AsyncNotifier<List<RecipeModel>> {
  @override
  Future<List<RecipeModel>> build() =>
      ref.watch(favoritesStorageServiceProvider).loadFavorites();

  Future<void> toggleFavorite(RecipeModel recipe) async {
    final favorites = state.asData?.value;
    if (favorites == null) {
      return;
    }
    final isFavorite = favorites.any((item) => item.id == recipe.id);
    final updatedFavorites = isFavorite
        ? favorites.where((item) => item.id != recipe.id).toList()
        : [...favorites, recipe];
    try {
      await ref
          .read(favoritesStorageServiceProvider)
          .saveFavorites(updatedFavorites);

      state = AsyncData(updatedFavorites);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}

final favoritesProvider =
    AsyncNotifierProvider<FavoritesNotifier, List<RecipeModel>>(
      FavoritesNotifier.new,
    );

final favoritesStorageServiceProvider = Provider<FavoritesStorageService>((
  ref,
) {
  final preferences = SharedPreferencesAsync();
  return FavoritesStorageService(preferences);
});
