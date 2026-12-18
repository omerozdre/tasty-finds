import 'package:flutter/material.dart';
import 'package:tasty_finds/core/constants/app_strings.dart';
import 'package:tasty_finds/core/extensions/context_extensions.dart';
import 'package:tasty_finds/core/theme/app_colors.dart';
import 'package:tasty_finds/views/recipe_detail/recipe_detail_view.dart';
import 'package:tasty_finds/models/recipe_model.dart';
import 'package:tasty_finds/widgets/recipe_info_badge.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key, required this.recipe});
  final RecipeModel recipe;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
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
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      RecipeInfoBadge(
                        text:
                            '${recipe.totalTimeMinutes} ${AppStrings.minutesAbbreviation}',
                        icon: Icons.schedule,
                        iconColor: context.colorScheme.primary,
                        iconSize: 16,
                      ),
                      RecipeInfoBadge(
                        text: recipe.difficulty,
                        icon: Icons.circle,
                        iconColor: AppColors.difficultyIndicator,
                        iconSize: 10,
                      ),
                      RecipeInfoBadge(
                        text: recipe.rating.toStringAsFixed(1),
                        icon: Icons.star,
                        iconColor: AppColors.ratingStar,
                        iconSize: 16,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => RecipeDetailView(recipe: recipe),
            ),
          );
        },
      ),
    );
  }
}
