import 'package:flutter/material.dart';

import '../../../../app/app.dart';
import '../../../../app/main_shell.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/selectable_chip_card.dart';
import '../../../../data/models/user_preferences.dart';
import '../widgets/onboarding_progress.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  static const _totalSteps = 7;
  final _pageController = PageController();
  int _currentStep = 0;

  double _budget = 60;
  int _peopleCount = 2;
  DietType _dietType = DietType.normal;
  GoalType _goalType = GoalType.balanced;
  final Set<Appliance> _appliances = {Appliance.pan, Appliance.pot};
  final Set<SupermarketPreference> _supermarkets = {
    SupermarketPreference.mercadona,
  };

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentStep++);
    } else {
      _finishOnboarding();
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentStep--);
    } else {
      Navigator.of(context).pop();
    }
  }

  void _finishOnboarding() {
    final preferences = UserPreferences(
      weeklyBudget: _budget,
      peopleCount: _peopleCount,
      dietType: _dietType,
      goalType: _goalType,
      appliances: Set.from(_appliances),
      favoriteSupermarkets: Set.from(_supermarkets),
      hasCompletedOnboarding: true,
    );

    PreferencesScope.of(context).completeOnboarding(preferences);

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => const MainShell(initialIndex: 1),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _previousStep,
        ),
        title: Text('Paso ${_currentStep + 1} de $_totalSteps'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: OnboardingProgress(
              currentStep: _currentStep,
              totalSteps: _totalSteps,
            ),
          ),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildBudgetStep(),
                _buildPeopleStep(),
                _buildDietStep(),
                _buildGoalStep(),
                _buildAppliancesStep(),
                _buildSupermarketsStep(),
                _buildSummaryStep(),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: PrimaryButton(
              label: _currentStep == _totalSteps - 1
                  ? 'Generar menú'
                  : 'Continuar',
              icon: _currentStep == _totalSteps - 1
                  ? Icons.check_circle_outline
                  : Icons.arrow_forward,
              onPressed: _nextStep,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepContainer({
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 15,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 28),
          child,
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildBudgetStep() {
    return _buildStepContainer(
      title: '¿Cuál es tu presupuesto semanal?',
      subtitle: 'Ajusta el slider según lo que quieras gastar en comida.',
      child: Column(
        children: [
          Text(
            Formatters.currency(_budget),
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'por semana',
            style: TextStyle(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 32),
          Slider(
            value: _budget,
            min: 20,
            max: 120,
            divisions: 20,
            label: Formatters.currency(_budget),
            onChanged: (value) => setState(() => _budget = value),
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('20 €', style: TextStyle(color: AppColors.textSecondary)),
              Text('120 €', style: TextStyle(color: AppColors.textSecondary)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPeopleStep() {
    return _buildStepContainer(
      title: '¿Para cuántas personas?',
      subtitle: 'Adaptaremos las cantidades del menú y la lista de la compra.',
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _counterButton(
              icon: Icons.remove,
              onPressed: _peopleCount > 1
                  ? () => setState(() => _peopleCount--)
                  : null,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  Text(
                    '$_peopleCount',
                    style: const TextStyle(
                      fontSize: 56,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  Text(
                    _peopleCount == 1 ? 'persona' : 'personas',
                    style: const TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            _counterButton(
              icon: Icons.add,
              onPressed: _peopleCount < 8
                  ? () => setState(() => _peopleCount++)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _counterButton({
    required IconData icon,
    required VoidCallback? onPressed,
  }) {
    return Material(
      color: onPressed != null
          ? AppColors.primary.withValues(alpha: 0.12)
          : Colors.grey.shade200,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: 56,
          height: 56,
          child: Icon(
            icon,
            color: onPressed != null ? AppColors.primary : Colors.grey,
          ),
        ),
      ),
    );
  }

  Widget _buildDietStep() {
    return _buildStepContainer(
      title: '¿Qué tipo de dieta prefieres?',
      subtitle: 'Selecciona la opción que mejor se adapte a ti.',
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: DietType.values.map((diet) {
          return SizedBox(
            width: (MediaQuery.of(context).size.width - 50) / 2,
            child: SelectableChipCard(
              label: diet.label,
              isSelected: _dietType == diet,
              onTap: () => setState(() => _dietType = diet),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildGoalStep() {
    return _buildStepContainer(
      title: '¿Cuál es tu objetivo?',
      subtitle: 'Personalizaremos las recetas según lo que busques.',
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: GoalType.values.map((goal) {
          return SizedBox(
            width: (MediaQuery.of(context).size.width - 50) / 2,
            child: SelectableChipCard(
              label: goal.label,
              isSelected: _goalType == goal,
              onTap: () => setState(() => _goalType = goal),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAppliancesStep() {
    return _buildStepContainer(
      title: '¿Qué electrodomésticos tienes?',
      subtitle: 'Puedes seleccionar varios. Solo te propondremos recetas factibles.',
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.9,
        children: Appliance.values.map((appliance) {
          final isSelected = _appliances.contains(appliance);
          return SelectableChipCard(
            label: appliance.label,
            emoji: appliance.emoji,
            isSelected: isSelected,
            onTap: () {
              setState(() {
                if (isSelected) {
                  _appliances.remove(appliance);
                } else {
                  _appliances.add(appliance);
                }
              });
            },
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSupermarketsStep() {
    return _buildStepContainer(
      title: '¿Dónde sueles comprar?',
      subtitle: 'Compararemos precios en tus supermercados favoritos.',
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: SupermarketPreference.values.map((supermarket) {
          final isSelected = _supermarkets.contains(supermarket);
          return SizedBox(
            width: (MediaQuery.of(context).size.width - 50) / 2,
            child: SelectableChipCard(
              label: supermarket.label,
              emoji: supermarket.emoji,
              isSelected: isSelected,
              onTap: () {
                setState(() {
                  if (supermarket == SupermarketPreference.noPreference) {
                    _supermarkets
                      ..clear()
                      ..add(supermarket);
                  } else {
                    _supermarkets.remove(SupermarketPreference.noPreference);
                    if (isSelected) {
                      _supermarkets.remove(supermarket);
                    } else {
                      _supermarkets.add(supermarket);
                    }
                  }
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSummaryStep() {
    return _buildStepContainer(
      title: 'Resumen de preferencias',
      subtitle: 'Revisa todo antes de generar tu menú semanal.',
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          children: [
            _summaryRow('Presupuesto', Formatters.currency(_budget)),
            _summaryRow('Personas', '$_peopleCount'),
            _summaryRow('Dieta', _dietType.label),
            _summaryRow('Objetivo', _goalType.label),
            _summaryRow(
              'Electrodomésticos',
              _appliances.map((a) => a.label).join(', '),
            ),
            _summaryRow(
              'Supermercados',
              _supermarkets.map((s) => s.label).join(', '),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
