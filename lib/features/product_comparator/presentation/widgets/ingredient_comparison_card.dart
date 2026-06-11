import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/mealmate_card.dart';
import '../../../../data/mock/mock_products.dart';
import '../../../../data/models/ingredient.dart';
import 'product_option_tile.dart';

class IngredientComparisonCard extends StatelessWidget {
  const IngredientComparisonCard({
    super.key,
    required this.ingredient,
  });

  final Ingredient ingredient;

  @override
  Widget build(BuildContext context) {
    final products = MockProducts.productsForIngredient(ingredient.id);
    final cheapestPrice =
        products.isNotEmpty ? products.first.price : double.infinity;

    return MealMateCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(ingredient.icon, style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ingredient.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      ingredient.category,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...products.map(
            (product) => ProductOptionTile(
              product: product,
              isCheapest: product.price == cheapestPrice,
            ),
          ),
        ],
      ),
    );
  }
}
