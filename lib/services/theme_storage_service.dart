import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeStorageService {
  final SharedPreferencesAsync _preferences;

  ThemeStorageService(this._preferences);

  static const String _themeMode = 'theme_mode';

  Future<void> saveThemeMode(ThemeMode mode) async {
    await _preferences.setString(_themeMode, mode.name);
  }

  Future<ThemeMode> loadThemeMode() async {
    final saveMode = await _preferences.getString(_themeMode);
    if (saveMode == 'dark') {
      return ThemeMode.dark;
    }
    if (saveMode == 'light') {
      return ThemeMode.light;
    }
    return ThemeMode.system;
  }
}
