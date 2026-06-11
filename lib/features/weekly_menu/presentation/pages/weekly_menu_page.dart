import 'package:flutter/material.dart';

import '../../../../app/app.dart';
import '../../../../app/routes.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../data/models/meal_plan.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/section_header.dart';
import '../widgets/budget_summary_card.dart';
import '../widgets/meal_day_card.dart';
import '../widgets/supermarket_comparison_card.dart';

class WeeklyMenuPage extends StatelessWidget {
  const WeeklyMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = PreferencesScope.of(context);
    final mealPlan = controller.mealPlan;

    return SafeArea(
      child: mealPlan == null
          ? _buildEmptyState(context)
          : _buildContent(context, mealPlan),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.restaurant_menu,
              size: 64,
              color: AppColors.primary.withValues(alpha: 0.4),
            ),
            const SizedBox(height: 20),
            const Text(
              'Aún no tienes un menú',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Completa el onboarding para generar tu menú semanal personalizado.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Crear mi menú',
              icon: Icons.auto_awesome,
              isExpanded: false,
              onPressed: () {
                Navigator.of(context).pushNamed(AppRoutes.onboarding);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, MealPlan mealPlan) {
    return DefaultTabController(
      length: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Menú semanal',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                BudgetSummaryCard(mealPlan: mealPlan),
                const SizedBox(height: 16),
                TabBar(
                  labelColor: AppColors.primary,
                  unselectedLabelColor: AppColors.textSecondary,
                  indicatorColor: AppColors.primary,
                  tabs: const [
                    Tab(text: 'Comidas'),
                    Tab(text: 'Lista de la compra'),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                ListView.separated(
                  padding: const EdgeInsets.all(20),
                  itemCount: mealPlan.days.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, index) =>
                      MealDayCard(day: mealPlan.days[index]),
                ),
                ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    ...mealPlan.shoppingList.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: Colors.grey.shade200),
                          ),
                          tileColor: AppColors.surface,
                          title: Text(item.name),
                          subtitle: Text(
                            '${Formatters.quantity(item.quantity)} ${item.unit}',
                          ),
                          trailing: Text(
                            Formatters.currency(item.estimatedPrice),
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const SectionHeader(
                      title: 'Comparativa de supermercados',
                      subtitle: 'Precio total estimado por cadena',
                    ),
                    SupermarketComparisonCard(
                      comparisons: mealPlan.supermarketComparisons,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: PrimaryButton(
              label: 'Modificar preferencias',
              icon: Icons.tune,
              onPressed: () {
                Navigator.of(context).pushNamed(AppRoutes.onboarding);
              },
            ),
          ),
        ],
      ),
    );
  }
}
