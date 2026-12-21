import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/app_colors.dart';
import '../widgets/meal_card.dart';
import '../widgets/search_field.dart';

class MealListScreen extends StatefulWidget {
  final Category category;

  const MealListScreen({super.key, required this.category});

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealService _service = MealService();
  List<Meal> _meals = [];
  List<Meal> _visibleMeals = [];
  String _query = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    _meals = await _service.getMeals(category: widget.category.name);
    _visibleMeals = _meals;
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _searchMeals(String value) async {
    final query = value.trim();
    _query = query;
    if (query.isEmpty) {
      setState(() => _visibleMeals = _meals);
      return;
    }

    final result = await _service.searchMeals(
      query: query,
      category: widget.category.name,
    );
    if (mounted && query == _query) {
      setState(() => _visibleMeals = result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.name, style: const TextStyle(fontSize: 18)),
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
    return Column(
      children: [
        SearchField(label: 'Пребарај јадење', onChanged: _searchMeals),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) => GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: constraints.maxWidth > 600 ? 4 : 2,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
                childAspectRatio: 0.85,
              ),
              itemCount: _visibleMeals.length,
              itemBuilder: (context, index) =>
                  MealCard(meal: _visibleMeals[index]),
            ),
          ),
        ),
      ],
    );
  }
}
