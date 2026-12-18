import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasty_finds/core/constants/app_strings.dart';
import 'package:tasty_finds/core/extensions/context_extensions.dart';
import 'package:tasty_finds/viewmodels/recipe_view_model.dart';
import 'package:tasty_finds/views/discover/widgets/discover_theme_switch.dart';
import 'package:tasty_finds/widgets/recipe_card.dart';

class RecipeView extends ConsumerWidget {
  const RecipeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = context.textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      AppStrings.appName,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const DiscoverThemeSwitch(),
                ],
              ),
              Text(AppStrings.discoverSubtitle, style: textTheme.bodyMedium),
              SizedBox(height: 12),
              TextField(
                decoration: InputDecoration(
                  hintText: AppStrings.searchRecipesHint,
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                textInputAction: TextInputAction.search,

                onChanged: (value) {
                  ref
                      .read(recipeViewModelProvider.notifier)
                      .searchRecipes(value);
                },
              ),
              SizedBox(height: 12),
              Expanded(
                child: ref
                    .watch(recipeViewModelProvider)
                    .when(
                      error: (error, stackTrace) {
                        return const Text(AppStrings.recipesLoadError);
                      },
                      loading: () {
                        return const Center(child: CircularProgressIndicator());
                      },
                      data: (recipes) {
                        if (recipes.isEmpty) {
                          return const Center(
                            child: Text(AppStrings.noRecipesFound),
                          );
                        }

                        return ListView.builder(
                          itemCount: recipes.length,
                          itemBuilder: (context, index) {
                            return RecipeCard(recipe: recipes[index]);
                          },
                        );
                      },
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
