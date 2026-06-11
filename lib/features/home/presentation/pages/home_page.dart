import 'package:flutter/material.dart';

import '../../../../app/routes.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/primary_button.dart';
import '../widgets/quick_access_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.onNavigateToTab,
  });

  final void Function(int index) onNavigateToTab;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 28),
            _buildHeroCard(context),
            const SizedBox(height: 32),
            const Text(
              'Explora MealMate',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            QuickAccessTile(
              icon: Icons.restaurant_menu,
              title: 'Menú semanal',
              subtitle: 'Consulta tu plan de comidas',
              color: AppColors.primary,
              onTap: () => onNavigateToTab(1),
            ),
            const SizedBox(height: 10),
            QuickAccessTile(
              icon: Icons.compare_arrows,
              title: 'Comparador de precios',
              subtitle: 'Encuentra el super más barato',
              color: AppColors.primaryLight,
              onTap: () => onNavigateToTab(2),
            ),
            const SizedBox(height: 10),
            QuickAccessTile(
              icon: Icons.person,
              title: 'Mi perfil',
              subtitle: 'Preferencias y historial',
              color: AppColors.primaryDark,
              onTap: () => onNavigateToTab(3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.eco,
            color: AppColors.primary,
            size: 28,
          ),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.appName,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              AppStrings.claim,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primaryLight],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tu compra semanal,\ninteligente',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            AppStrings.homeDescription,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.9),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: AppStrings.createMenu,
            icon: Icons.auto_awesome,
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.onboarding);
            },
          ),
        ],
      ),
    );
  }
}
