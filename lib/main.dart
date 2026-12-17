import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasty_finds/core/constants/app_strings.dart';
import 'package:tasty_finds/core/theme/app_theme.dart';
import 'package:tasty_finds/providers/theme_mode_provider.dart';
import 'package:tasty_finds/services/theme_storage_service.dart';
import 'package:tasty_finds/views/navigation/main_navigation_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final themeStorage = ThemeStorageService(SharedPreferencesAsync());
  final initialThemeMode = await themeStorage.loadThemeMode();
  runApp(
    ProviderScope(
      overrides: [initialThemeMdeProvider.overrideWithValue(initialThemeMode)],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,

      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ref.watch(themeModeProvider),
      home: const MainNavigationView(),
    );
  }
}
