import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../data/mock/mock_products.dart';
import '../../../../data/models/ingredient.dart';
import '../widgets/ingredient_comparison_card.dart';

class ProductComparatorPage extends StatefulWidget {
  const ProductComparatorPage({super.key});

  @override
  State<ProductComparatorPage> createState() => _ProductComparatorPageState();
}

class _ProductComparatorPageState extends State<ProductComparatorPage> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Ingredient> get _filteredIngredients {
    if (_query.isEmpty) return MockProducts.ingredients;
    return MockProducts.ingredients
        .where(
          (i) => i.name.toLowerCase().contains(_query.toLowerCase()),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final ingredients = _filteredIngredients;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Comparador',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Compara precios entre supermercados españoles',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Buscar ingrediente...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _query.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          )
                        : null,
                  ),
                  onChanged: (value) => setState(() => _query = value),
                ),
              ],
            ),
          ),
          Expanded(
            child: ingredients.isEmpty
                ? const Center(
                    child: Text(
                      'No se encontraron ingredientes',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(20),
                    itemCount: ingredients.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, index) => IngredientComparisonCard(
                      ingredient: ingredients[index],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
