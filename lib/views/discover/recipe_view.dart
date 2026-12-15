import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasty_finds/core/constants/app_strings.dart';
import 'package:tasty_finds/core/theme/theme_mode_provider.dart';
import 'package:tasty_finds/viewmodels/recipe_view_model.dart';
import 'package:tasty_finds/widgets/recipe_card.dart';

class RecipeView extends ConsumerStatefulWidget {
  const RecipeView({super.key});

  @override
  ConsumerState<RecipeView> createState() => _RecipeViewState();
}

class _RecipeViewState extends ConsumerState<RecipeView> {
  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final isDark = brightness == Brightness.dark;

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
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.light_mode, size: 18),
                      Tooltip(
                        message: isDark
                            ? AppStrings.switchToLightTheme
                            : AppStrings.switchToDarkTheme,
                        child: CupertinoSwitch(
                          value: isDark,
                          activeTrackColor: Theme.of(context).colorScheme.primary,
                          onChanged: (value) {
                            ref
                                .read(themeModeProvider.notifier)
                                .setThemeMode(
                                  value ? ThemeMode.dark : ThemeMode.light,
                                );
                          },
                        ),
                      ),
                      const Icon(Icons.dark_mode, size: 18),
                    ],
                  ),
                ],
              ),
              Text(
                AppStrings.discoverSubtitle,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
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
