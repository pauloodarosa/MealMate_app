import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/mealmate_card.dart';
import '../../../../data/models/meal_plan.dart';

class BudgetSummaryCard extends StatelessWidget {
  const BudgetSummaryCard({super.key, required this.mealPlan});

  final MealPlan mealPlan;

  @override
  Widget build(BuildContext context) {
    final withinBudget = mealPlan.isWithinBudget;

    return MealMateCard(
      color: withinBudget
          ? AppColors.cheapest.withValues(alpha: 0.4)
          : const Color(0xFFFFF3E0),
      borderColor: withinBudget ? AppColors.cheapestBorder : AppColors.warning,
      child: Row(
        children: [
          Icon(
            withinBudget ? Icons.check_circle : Icons.warning_amber_rounded,
            color: withinBudget ? AppColors.success : AppColors.warning,
            size: 32,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  withinBudget
                      ? 'Dentro del presupuesto'
                      : 'Supera el presupuesto',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Coste estimado: ${Formatters.currency(mealPlan.estimatedCost)} '
                  '/ ${Formatters.currency(mealPlan.budget)}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
