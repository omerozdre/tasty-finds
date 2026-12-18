import 'package:flutter/material.dart';
import 'package:tasty_finds/core/constants/app_strings.dart';
import 'package:tasty_finds/core/extensions/context_extensions.dart';

class RecipeIngredients extends StatelessWidget {
  const RecipeIngredients({super.key, required this.ingredients});

  final List<String> ingredients;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.ingredientsTitle, style: context.textTheme.titleLarge),
        const SizedBox(height: 12),
        for (final ingredient in ingredients)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Icon(
                    Icons.circle,
                    size: 8,
                    color: context.colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(ingredient)),
              ],
            ),
          ),
      ],
    );
  }
}
