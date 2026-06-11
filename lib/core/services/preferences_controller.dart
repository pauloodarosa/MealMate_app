import 'package:flutter/foundation.dart';

import '../../data/mock/mock_meal_plan.dart';
import '../../data/models/meal_plan.dart';
import '../../data/models/user_preferences.dart';

class PreferencesController extends ChangeNotifier {
  UserPreferences _preferences = const UserPreferences();
  MealPlan? _mealPlan;

  UserPreferences get preferences => _preferences;
  MealPlan? get mealPlan => _mealPlan;
  bool get hasMealPlan => _mealPlan != null;

  void updatePreferences(UserPreferences preferences) {
    _preferences = preferences;
    notifyListeners();
  }

  void completeOnboarding(UserPreferences preferences) {
    _preferences = preferences.copyWith(hasCompletedOnboarding: true);
    _mealPlan = MockMealPlan.generate(preferences: _preferences);
    notifyListeners();
  }

  void regenerateMealPlan() {
    _mealPlan = MockMealPlan.generate(preferences: _preferences);
    notifyListeners();
  }
}
