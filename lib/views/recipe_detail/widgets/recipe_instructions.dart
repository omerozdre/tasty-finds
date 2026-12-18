import 'package:flutter/material.dart';
import 'package:tasty_finds/core/constants/app_strings.dart';
import 'package:tasty_finds/core/extensions/context_extensions.dart';

class RecipeInstructions extends StatelessWidget {
  const RecipeInstructions({super.key, required this.instructions});

  final List<String> instructions;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.instructionsTitle, style: context.textTheme.titleLarge),
        const SizedBox(height: 12),
        for (var index = 0; index < instructions.length; index++)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: colorScheme.primaryContainer,
                  foregroundColor: colorScheme.onPrimaryContainer,
                  child: Text('${index + 1}'),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(instructions[index])),
              ],
            ),
          ),
      ],
    );
  }
}
