import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/mealmate_card.dart';
import '../../../../data/models/meal_plan.dart';

class MealDayCard extends StatelessWidget {
  const MealDayCard({super.key, required this.day});

  final MealDay day;

  @override
  Widget build(BuildContext context) {
    return MealMateCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            day.dayName,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 12),
          _mealRow('Desayuno', day.breakfast),
          const Divider(height: 20),
          _mealRow('Comida', day.lunch),
          const Divider(height: 20),
          _mealRow('Cena', day.dinner),
        ],
      ),
    );
  }

  Widget _mealRow(String label, Meal meal) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 72,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                meal.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${meal.calories} kcal · ${meal.prepTimeMinutes} min',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
