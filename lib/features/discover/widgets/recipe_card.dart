import 'package:flutter/material.dart';
import 'package:tasty_finds/features/discover/model/recipe_model.dart';
import 'package:tasty_finds/features/discover/widgets/recipe_info_badge.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key, required this.recipe});
  final RecipeModel recipe;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            recipe.image,
            width: double.infinity,
            height: 180,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.restaurant),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recipe.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    RecipeInfoBadge(
                      text: '${recipe.totalTimeMinutes} min',
                      icon: Icons.schedule,
                      iconColor: Theme.of(context).colorScheme.primary,
                      iconSize: 16,
                    ),
                    RecipeInfoBadge(
                      text: recipe.difficulty,
                      icon: Icons.circle,
                      iconColor: Colors.orange,
                      iconSize: 10,
                    ),
                    RecipeInfoBadge(
                      text: recipe.rating.toStringAsFixed(1),
                      icon: Icons.star,
                      iconColor: Colors.orange,
                      iconSize: 16,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
