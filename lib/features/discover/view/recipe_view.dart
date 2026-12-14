import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasty_finds/features/discover/viewmodel/recipe_view_model.dart';
import 'package:tasty_finds/features/discover/widgets/recipe_card.dart';

class RecipeView extends ConsumerStatefulWidget {
  const RecipeView({super.key});

  @override
  ConsumerState<RecipeView> createState() => _RecipeViewState();
}

class _RecipeViewState extends ConsumerState<RecipeView> {
  final String _title = 'Tasty Finds';
  final String _subTitle = 'What shall we cook today?';
  final String _searchTitle = 'Search recipes...';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(_subTitle, style: Theme.of(context).textTheme.bodyMedium),
              Expanded(
                child: ref
                    .watch(recipeViewModelProvider)
                    .when(
                      error: (error, stackTrace) {
                        return const Text('Recipes could not be loaded');
                      },
                      loading: () {
                        return const Center(child: CircularProgressIndicator());
                      },
                      data: (recipes) {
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
