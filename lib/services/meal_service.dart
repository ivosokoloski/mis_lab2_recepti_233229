import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';
import '../models/recipe.dart';

class MealService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<Map<String, dynamic>> _getData(String path) async {
    final response = await http.get(Uri.parse('$_baseUrl/$path'));
    if (response.statusCode != 200) {
      throw Exception('Status code: ${response.statusCode}');
    }
    return json.decode(response.body);
  }

  Future<List<Category>> getCategories() async {
    final data = await _getData('categories.php');
    final List<dynamic> list = data['categories'];
    return list.map((item) => Category.fromJson(item)).toList();
  }

  Future<List<Meal>> getMeals({required String category}) async {
    final data = await _getData(
      'filter.php?c=${Uri.encodeQueryComponent(category)}',
    );
    final List<dynamic> list = data['meals'] ?? [];
    return list.map((item) => Meal.fromJson(item)).toList();
  }

  Future<List<Meal>> searchMeals({
    required String query,
    required String category,
  }) async {
    final data = await _getData(
      'search.php?s=${Uri.encodeQueryComponent(query)}',
    );
    final List<dynamic> list = data['meals'] ?? [];
    return list
        .where((item) => item['strCategory'] == category)
        .map((item) => Meal.fromJson(item))
        .toList();
  }

  Future<Recipe> getRecipe({required String id}) async {
    final data = await _getData('lookup.php?i=$id');
    return Recipe.fromJson(data['meals'][0]);
  }

  Future<Recipe> getRandomRecipe() async {
    final data = await _getData('random.php');
    return Recipe.fromJson(data['meals'][0]);
  }
}
