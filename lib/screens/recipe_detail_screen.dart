import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/recipe.dart';
import '../services/meal_service.dart';
import '../widgets/app_colors.dart';
import '../widgets/food_image.dart';
import '../widgets/info_row.dart';
import '../widgets/section_card.dart';

class RecipeDetailScreen extends StatefulWidget {
  final String? mealId;

  const RecipeDetailScreen({super.key, this.mealId});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  final MealService _service = MealService();
  late Recipe _recipe;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRecipe();
  }

  Future<void> _loadRecipe() async {
    final mealId = widget.mealId;
    _recipe = mealId == null
        ? await _service.getRandomRecipe()
        : await _service.getRecipe(id: mealId);
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.mealId == null ? 'Рандом рецепт на денот' : 'Детали за рецепт',
          style: const TextStyle(fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Card(
            color: Colors.white,
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: SizedBox(height: 240, child: FoodImage(url: _recipe.image)),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _recipe.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 6),
          SectionCard(
            icon: Icons.shopping_basket,
            title: 'Состојки',
            child: Column(
              children: [
                for (final ingredient in _recipe.ingredients)
                  InfoRow(
                    icon: Icons.check,
                    label: ingredient.name,
                    value: ingredient.measure,
                  ),
              ],
            ),
          ),
          SectionCard(
            icon: Icons.menu_book,
            title: 'Инструкции',
            child: Text(_recipe.instructions),
          ),
          if (_recipe.youtube.isNotEmpty)
            SectionCard(
              icon: Icons.play_circle,
              title: 'YouTube',
              child: GestureDetector(
                onTap: () => launchUrl(Uri.parse(_recipe.youtube)),
                child: Text(
                  _recipe.youtube,
                  style: const TextStyle(
                    color: AppColors.primary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
