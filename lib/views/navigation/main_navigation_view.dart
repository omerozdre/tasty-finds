import 'package:flutter/material.dart';
import 'package:tasty_finds/core/constants/app_strings.dart';
import 'package:tasty_finds/core/extensions/context_extensions.dart';
import 'package:tasty_finds/views/discover/recipe_view.dart';
import 'package:tasty_finds/views/favorites/favorites_view.dart';

class MainNavigationView extends StatefulWidget {
  const MainNavigationView({super.key});

  @override
  State<MainNavigationView> createState() => _MainNavigationViewState();
}

class _MainNavigationViewState extends State<MainNavigationView> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final surfaceContainer = context.colorScheme.surfaceContainer;

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: const [RecipeView(), FavoritesView()],
      ),
      bottomNavigationBar: ColoredBox(
        color: surfaceContainer,
        child: Transform.translate(
          offset: const Offset(0, 4),
          child: NavigationBar(
            backgroundColor: surfaceContainer,
            height: 54,
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              FocusManager.instance.primaryFocus?.unfocus();
              setState(() {
                _selectedIndex = index;
              });
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.explore_outlined),
                selectedIcon: Icon(Icons.explore),
                label: AppStrings.discoverTab,
              ),
              NavigationDestination(
                icon: Icon(Icons.favorite_border),
                selectedIcon: Icon(Icons.favorite),
                label: AppStrings.favoritesTab,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
