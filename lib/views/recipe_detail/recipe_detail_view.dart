import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasty_finds/core/constants/app_strings.dart';
import 'package:tasty_finds/core/extensions/context_extensions.dart';
import 'package:tasty_finds/core/theme/app_colors.dart';
import 'package:tasty_finds/providers/favorites_provider.dart';
import 'package:tasty_finds/models/recipe_model.dart';
import 'package:tasty_finds/views/recipe_detail/widgets/recipe_ingredients.dart';
import 'package:tasty_finds/views/recipe_detail/widgets/recipe_instructions.dart';

class RecipeDetailView extends ConsumerWidget {
  const RecipeDetailView({super.key, required this.recipe});

  final RecipeModel recipe;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final placeholderColor = context.colorScheme.surfaceContainerHighest;
    final favoritesAsync = ref.watch(favoritesProvider);
    final favorites = favoritesAsync.asData?.value;
    final isFavorite = favorites?.any((item) => item.id == recipe.id) ?? false;

    return Scaffold(
      appBar: AppBar(title: Text(recipe.name)),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Stack(
                children: [
                  Image.network(
                    recipe.image,
                    width: double.infinity,
                    height: 400,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 400,
                      width: double.infinity,
                      color: placeholderColor,
                      child: const Icon(Icons.restaurant, size: 64),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: IconButton.filled(
                      tooltip: isFavorite
                          ? AppStrings.removeFromFavorites
                          : AppStrings.addToFavorites,
                      isSelected: isFavorite,
                      onPressed: favorites == null
                          ? null
                          : () {
                              ref
                                  .read(favoritesProvider.notifier)
                                  .toggleFavorite(recipe);
                            },
                      icon: const Icon(Icons.favorite_border),
                      selectedIcon: const Icon(Icons.favorite),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(recipe.name, style: context.textTheme.headlineSmall),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        Chip(
                          avatar: const Icon(Icons.schedule, size: 18),
                          label: Text(
                            '${recipe.totalTimeMinutes} ${AppStrings.minutesAbbreviation}',
                          ),
                        ),
                        Chip(label: Text(recipe.difficulty)),
                        Chip(label: Text(recipe.cuisine)),
                        Chip(
                          avatar: const Icon(
                            Icons.star,
                            size: 18,
                            color: AppColors.ratingStar,
                          ),
                          label: Text(recipe.rating.toStringAsFixed(1)),
                        ),
                        Chip(
                          label: Text(
                            '${recipe.caloriesPerServing} ${AppStrings.caloriesPerServingUnit}',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    RecipeIngredients(ingredients: recipe.ingredients),
                    const SizedBox(height: 24),
                    RecipeInstructions(instructions: recipe.instructions),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
