import 'package:material_ui/material_ui.dart';

import 'models/category.dart';
import 'screens/category_list_screen.dart';
import 'screens/meal_list_screen.dart';
import 'screens/recipe_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Рецепти',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0E7C66)),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const CategoryListScreen(),
        '/meals': (context) {
          final category = ModalRoute.of(context)!.settings.arguments;
          return category is Category
              ? MealListScreen(category: category)
              : const CategoryListScreen();
        },
        '/details': (context) {
          final mealId = ModalRoute.of(context)!.settings.arguments;
          return mealId is String
              ? RecipeDetailScreen(mealId: mealId)
              : const CategoryListScreen();
        },
        '/random': (context) => const RecipeDetailScreen(),
      },
    );
  }
}
