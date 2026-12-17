import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tasty_finds/services/theme_storage_service.dart';

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ref.watch(initialThemeMdeProvider);

  Future<void> setThemeMode(ThemeMode mode) async {
    await ref.read(themeStorageServiceProvider).saveThemeMode(mode);
    state = mode;
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

final themeStorageServiceProvider = Provider<ThemeStorageService>((ref) {
  final preferences = SharedPreferencesAsync();
  return ThemeStorageService(preferences);
});

final initialThemeMdeProvider = Provider<ThemeMode>((ref) {
  return ThemeMode.system;
});
