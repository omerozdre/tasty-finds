import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasty_finds/features/discover/model/recipe_model.dart';
import 'package:tasty_finds/features/discover/providers/recipe_service_provider.dart';

class RecipeViewModel extends AsyncNotifier<List<RecipeModel>> {
  @override
  Future<List<RecipeModel>> build() {
    return ref.watch(recipeServiceProvider).fetchRecipes();
  }
}

final recipeViewModelProvider =
    AsyncNotifierProvider<RecipeViewModel, List<RecipeModel>>(
      RecipeViewModel.new,
    );
