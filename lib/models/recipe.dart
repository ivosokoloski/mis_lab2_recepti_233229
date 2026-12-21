import 'ingredient.dart';

class Recipe {
  final String name;
  final String image;
  final String instructions;
  final String youtube;
  final List<Ingredient> ingredients;

  const Recipe({
    required this.name,
    required this.image,
    required this.instructions,
    required this.youtube,
    required this.ingredients,
  });

  Recipe.fromJson(Map<String, dynamic> data)
    : name = data['strMeal'],
      image = data['strMealThumb'] ?? '',
      instructions = data['strInstructions'] ?? '',
      youtube = data['strYoutube'] ?? '',
      ingredients = _readIngredients(data);

  static List<Ingredient> _readIngredients(Map<String, dynamic> data) {
    final List<Ingredient> ingredients = [];
    for (var i = 1; i <= 20; i++) {
      final String name = data['strIngredient$i'] ?? '';
      final String measure = data['strMeasure$i'] ?? '';
      if (name.trim().isNotEmpty) {
        ingredients.add(Ingredient(name: name.trim(), measure: measure.trim()));
      }
    }
    return ingredients;
  }
}
