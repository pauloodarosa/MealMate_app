enum DietType {
  normal('Normal'),
  highProtein('Alta en proteína'),
  vegetarian('Vegetariana'),
  vegan('Vegana'),
  mediterranean('Mediterránea');

  const DietType(this.label);
  final String label;
}

enum GoalType {
  eatHealthy('Comer sano'),
  gainMuscle('Ganar músculo'),
  loseFat('Perder grasa'),
  cookFast('Cocinar rápido'),
  balanced('Comida equilibrada');

  const GoalType(this.label);
  final String label;
}

enum Appliance {
  microwave('Microondas', '📡'),
  oven('Horno', '🔥'),
  airfryer('Airfryer', '🌬️'),
  pan('Sartén', '🍳'),
  pot('Olla', '🫕'),
  blender('Batidora', '🥤');

  const Appliance(this.label, this.emoji);
  final String label;
  final String emoji;
}

class UserPreferences {
  const UserPreferences({
    this.weeklyBudget = 60,
    this.peopleCount = 2,
    this.dietType = DietType.normal,
    this.goalType = GoalType.balanced,
    this.appliances = const {Appliance.pan, Appliance.pot},
    this.favoriteSupermarkets = const {SupermarketPreference.mercadona},
    this.hasCompletedOnboarding = false,
  });

  final double weeklyBudget;
  final int peopleCount;
  final DietType dietType;
  final GoalType goalType;
  final Set<Appliance> appliances;
  final Set<SupermarketPreference> favoriteSupermarkets;
  final bool hasCompletedOnboarding;

  UserPreferences copyWith({
    double? weeklyBudget,
    int? peopleCount,
    DietType? dietType,
    GoalType? goalType,
    Set<Appliance>? appliances,
    Set<SupermarketPreference>? favoriteSupermarkets,
    bool? hasCompletedOnboarding,
  }) {
    return UserPreferences(
      weeklyBudget: weeklyBudget ?? this.weeklyBudget,
      peopleCount: peopleCount ?? this.peopleCount,
      dietType: dietType ?? this.dietType,
      goalType: goalType ?? this.goalType,
      appliances: appliances ?? this.appliances,
      favoriteSupermarkets:
          favoriteSupermarkets ?? this.favoriteSupermarkets,
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
    );
  }
}

enum SupermarketPreference {
  mercadona('Mercadona', '🛒'),
  carrefour('Carrefour', '🏪'),
  lidl('Lidl', '🟡'),
  aldi('Aldi', '🔵'),
  dia('DIA', '🔴'),
  noPreference('Me da igual', '✨');

  const SupermarketPreference(this.label, this.emoji);
  final String label;
  final String emoji;
}
