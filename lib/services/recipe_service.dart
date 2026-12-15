import 'dart:io';

import 'package:dio/dio.dart';
import 'package:tasty_finds/models/recipe_model.dart';

class RecipeService {
  final Dio _dio;

  RecipeService(this._dio);

  final String _baseUrl = 'https://dummyjson.com/recipes';

  Future<List<RecipeModel>> fetchRecipes() async {
    final response = await _dio.get(_baseUrl);
    if (response.statusCode == HttpStatus.ok) {
      final jsonData = response.data;
      if (jsonData is Map<String, dynamic>) {
        final recipes = jsonData['recipes'];
        if (recipes is List) {
          return recipes.map((item) {
            if (item is! Map<String, dynamic>) {
              throw const FormatException('Invalid recipe item.');
            }

            return RecipeModel.fromJson(item);
          }).toList();
        }
      }
    }
    throw const FormatException('Invalid recipe response.');
  }
}
