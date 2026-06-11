import 'product.dart';

class Meal {
  const Meal({
    required this.name,
    required this.description,
    required this.calories,
    required this.prepTimeMinutes,
  });

  final String name;
  final String description;
  final int calories;
  final int prepTimeMinutes;
}

class MealDay {
  const MealDay({
    required this.dayName,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
  });

  final String dayName;
  final Meal breakfast;
  final Meal lunch;
  final Meal dinner;
}

class ShoppingIngredient {
  const ShoppingIngredient({
    required this.ingredientId,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.estimatedPrice,
  });

  final String ingredientId;
  final String name;
  final double quantity;
  final String unit;
  final double estimatedPrice;
}

class SupermarketComparison {
  const SupermarketComparison({
    required this.supermarket,
    required this.totalPrice,
    required this.isCheapest,
  });

  final Supermarket supermarket;
  final double totalPrice;
  final bool isCheapest;
}

class MealPlan {
  const MealPlan({
    required this.days,
    required this.shoppingList,
    required this.estimatedCost,
    required this.budget,
    required this.supermarketComparisons,
  });

  final List<MealDay> days;
  final List<ShoppingIngredient> shoppingList;
  final double estimatedCost;
  final double budget;
  final List<SupermarketComparison> supermarketComparisons;

  bool get isWithinBudget => estimatedCost <= budget;

  double get budgetDifference => budget - estimatedCost;
}
