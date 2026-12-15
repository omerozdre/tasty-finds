import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasty_finds/models/recipe_model.dart';
import 'package:tasty_finds/providers/recipe_service_provider.dart';

class RecipeViewModel extends AsyncNotifier<List<RecipeModel>> {
  List<RecipeModel> _allRecipes = [];
  String _searchText = '';

  @override
  Future<List<RecipeModel>> build() async {
    _allRecipes = await ref.watch(recipeServiceProvider).fetchRecipes();
    return _filterRecipes();
  }

  void searchRecipes(String query) {
    _searchText = query.trim().toLowerCase();
    // İlk yükleme tamamlanmadan yazılan metin build içinde uygulanır.
    if (state.asData == null) {
      return;
    }

    state = AsyncData(_filterRecipes());
  }

  List<RecipeModel> _filterRecipes() {
    if (_searchText.isEmpty) {
      return _allRecipes;
    }

    return _allRecipes.where((recipe) {
      return recipe.name.toLowerCase().contains(_searchText);
    }).toList();
  }
}

final recipeViewModelProvider =
    AsyncNotifierProvider<RecipeViewModel, List<RecipeModel>>(
      RecipeViewModel.new,
    );
