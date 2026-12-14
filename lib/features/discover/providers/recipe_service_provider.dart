import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tasty_finds/core/network/dio_provider.dart';
import 'package:tasty_finds/features/discover/service/recipe_service.dart';

/// Ortak Dio nesnesiyle RecipeService oluşturur ve
/// bu servise ihtiyaç duyan provider'lara erişim sağlar.
final recipeServiceProvider = Provider<RecipeService>((ref) {
  final dio = ref.watch(dioProvider);

  return RecipeService(dio);
});
