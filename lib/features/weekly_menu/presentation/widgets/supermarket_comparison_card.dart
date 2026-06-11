import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/mealmate_card.dart';
import '../../../../data/models/meal_plan.dart';

class SupermarketComparisonCard extends StatelessWidget {
  const SupermarketComparisonCard({
    super.key,
    required this.comparisons,
  });

  final List<SupermarketComparison> comparisons;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: comparisons.map((comparison) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: MealMateCard(
            color: comparison.isCheapest
                ? AppColors.cheapest.withValues(alpha: 0.5)
                : null,
            borderColor: comparison.isCheapest
                ? AppColors.cheapestBorder
                : null,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        comparison.supermarket.label,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (comparison.isCheapest) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'Más barato',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Text(
                  Formatters.currency(comparison.totalPrice),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: comparison.isCheapest
                        ? AppColors.primary
                        : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
