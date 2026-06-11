import 'package:flutter/material.dart';

import '../../../../app/app.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/mealmate_card.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../data/mock/mock_meal_plan.dart';
import '../widgets/profile_info_row.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const _mockName = 'María García';

  @override
  Widget build(BuildContext context) {
    final preferences = PreferencesScope.of(context).preferences;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Perfil',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            MealMateCard(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                    child: const Text(
                      'MG',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _mockName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'Cuenta demo',
                            style: TextStyle(
                              fontSize: 11,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Mis preferencias'),
            MealMateCard(
              child: Column(
                children: [
                  ProfileInfoRow(
                    icon: Icons.euro,
                    label: 'Presupuesto habitual',
                    value: Formatters.currency(preferences.weeklyBudget),
                  ),
                  const Divider(height: 1),
                  ProfileInfoRow(
                    icon: Icons.restaurant,
                    label: 'Dieta preferida',
                    value: preferences.dietType.label,
                  ),
                  const Divider(height: 1),
                  ProfileInfoRow(
                    icon: Icons.flag,
                    label: 'Objetivo',
                    value: preferences.goalType.label,
                  ),
                  const Divider(height: 1),
                  ProfileInfoRow(
                    icon: Icons.kitchen,
                    label: 'Electrodomésticos',
                    value: preferences.appliances
                        .map((a) => a.label)
                        .join(', '),
                  ),
                  const Divider(height: 1),
                  ProfileInfoRow(
                    icon: Icons.store,
                    label: 'Supermercados',
                    value: preferences.favoriteSupermarkets
                        .map((s) => s.label)
                        .join(', '),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Menús anteriores'),
            ...MockMealPlan.previousMenus.map(
              (menu) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: MealMateCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        size: 20,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              menu['title']!,
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              menu['date']!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        menu['cost']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Listas de compra anteriores'),
            ...MockMealPlan.previousShoppingLists.map(
              (list) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: MealMateCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.shopping_cart_outlined,
                        size: 20,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              list['title']!,
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              list['items']!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        list['cost']!,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
