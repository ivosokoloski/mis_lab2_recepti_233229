import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../services/meal_service.dart';
import '../widgets/app_colors.dart';
import '../widgets/category_card.dart';
import '../widgets/search_field.dart';

class CategoryListScreen extends StatefulWidget {
  const CategoryListScreen({super.key});

  @override
  State<CategoryListScreen> createState() => _CategoryListScreenState();
}

class _CategoryListScreenState extends State<CategoryListScreen> {
  final MealService _service = MealService();
  List<Category> _categories = [];
  List<Category> _visibleCategories = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    _categories = await _service.getCategories();
    _visibleCategories = _categories;
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  void _searchCategories(String value) {
    final query = value.trim().toLowerCase();
    setState(() {
      _visibleCategories = _categories
          .where((category) => category.name.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Рецепти - 233229', style: TextStyle(fontSize: 18)),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/random'),
            icon: const Icon(Icons.shuffle),
            tooltip: 'Рандом рецепт на денот',
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    return Column(
      children: [
        SearchField(label: 'Пребарај категорија', onChanged: _searchCategories),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: _visibleCategories.length,
            itemBuilder: (context, index) =>
                CategoryCard(category: _visibleCategories[index]),
          ),
        ),
      ],
    );
  }
}
