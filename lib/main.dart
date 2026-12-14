import 'package:flutter/material.dart';
import 'package:tasty_finds/core/theme/app_theme.dart';
import 'package:tasty_finds/features/discover/view/recipe_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tasty Finds',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      home: const RecipeView(),
    );
  }
}
