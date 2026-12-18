import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasty_finds/core/constants/app_strings.dart';
import 'package:tasty_finds/core/extensions/context_extensions.dart';
import 'package:tasty_finds/providers/theme_mode_provider.dart';

class DiscoverThemeSwitch extends ConsumerWidget {
  const DiscoverThemeSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.light_mode, size: 18),
        Tooltip(
          message: isDark
              ? AppStrings.switchToLightTheme
              : AppStrings.switchToDarkTheme,
          child: CupertinoSwitch(
            value: isDark,
            activeTrackColor: context.colorScheme.primary,
            onChanged: (value) {
              ref
                  .read(themeModeProvider.notifier)
                  .setThemeMode(value ? ThemeMode.dark : ThemeMode.light);
            },
          ),
        ),
        const Icon(Icons.dark_mode, size: 18),
      ],
    );
  }
}
