import 'package:flutter/material.dart';
import 'package:tasty_finds/core/extensions/context_extensions.dart';

class RecipeInfoBadge extends StatelessWidget {
  const RecipeInfoBadge({
    super.key,
    required this.text,
    required this.icon,
    required this.iconColor,
    required this.iconSize,
  });
  final String text;
  final IconData icon;
  final Color iconColor;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: iconSize, color: iconColor),
          const SizedBox(width: 6),
          Text(text),
        ],
      ),
    );
  }
}
