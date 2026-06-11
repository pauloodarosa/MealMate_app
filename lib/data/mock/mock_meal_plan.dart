import '../models/meal_plan.dart';
import '../models/product.dart';
import '../models/user_preferences.dart';
import 'mock_products.dart';

class MockMealPlan {
  MockMealPlan._();

  static MealPlan generate({required UserPreferences preferences}) {
    const days = [
      MealDay(
        dayName: 'Lunes',
        breakfast: Meal(
          name: 'Avena con plátano y frutos secos',
          description: 'Desayuno energético y saciante',
          calories: 420,
          prepTimeMinutes: 10,
        ),
        lunch: Meal(
          name: 'Pollo con arroz y brócoli',
          description: 'Plato equilibrado alto en proteína',
          calories: 580,
          prepTimeMinutes: 25,
        ),
        dinner: Meal(
          name: 'Ensalada de atún y huevo',
          description: 'Cena ligera y rápida',
          calories: 380,
          prepTimeMinutes: 15,
        ),
      ),
      MealDay(
        dayName: 'Martes',
        breakfast: Meal(
          name: 'Tostadas integrales con queso fresco',
          description: 'Desayuno proteico',
          calories: 350,
          prepTimeMinutes: 8,
        ),
        lunch: Meal(
          name: 'Pasta con tomate y zanahoria',
          description: 'Comida reconfortante',
          calories: 520,
          prepTimeMinutes: 20,
        ),
        dinner: Meal(
          name: 'Lentejas con verduras',
          description: 'Cena vegetariana nutritiva',
          calories: 410,
          prepTimeMinutes: 30,
        ),
      ),
      MealDay(
        dayName: 'Miércoles',
        breakfast: Meal(
          name: 'Yogur griego con manzana',
          description: 'Desayuno fresco',
          calories: 280,
          prepTimeMinutes: 5,
        ),
        lunch: Meal(
          name: 'Garbanzos salteados con verduras',
          description: 'Legumbres con fibra',
          calories: 490,
          prepTimeMinutes: 25,
        ),
        dinner: Meal(
          name: 'Pechuga a la plancha con lechuga',
          description: 'Cena baja en carbohidratos',
          calories: 360,
          prepTimeMinutes: 18,
        ),
      ),
      MealDay(
        dayName: 'Jueves',
        breakfast: Meal(
          name: 'Huevos revueltos con pan integral',
          description: 'Clásico desayuno español',
          calories: 400,
          prepTimeMinutes: 12,
        ),
        lunch: Meal(
          name: 'Arroz con pollo y tomate',
          description: 'Arroz meloso casero',
          calories: 560,
          prepTimeMinutes: 35,
        ),
        dinner: Meal(
          name: 'Ensalada mediterránea',
          description: 'Tomate, lechuga y aceite de oliva',
          calories: 320,
          prepTimeMinutes: 10,
        ),
      ),
      MealDay(
        dayName: 'Viernes',
        breakfast: Meal(
          name: 'Batido de leche, avena y plátano',
          description: 'Ideal para días activos',
          calories: 380,
          prepTimeMinutes: 5,
        ),
        lunch: Meal(
          name: 'Atún con pasta integral',
          description: 'Comida rápida y nutritiva',
          calories: 510,
          prepTimeMinutes: 15,
        ),
        dinner: Meal(
          name: 'Verduras al horno con huevo',
          description: 'Cena ligera al horno',
          calories: 340,
          prepTimeMinutes: 25,
        ),
      ),
      MealDay(
        dayName: 'Sábado',
        breakfast: Meal(
          name: 'Tostada con aceite de oliva y tomate',
          description: 'Desayuno mediterráneo',
          calories: 310,
          prepTimeMinutes: 8,
        ),
        lunch: Meal(
          name: 'Pollo con garbanzos',
          description: 'Plato contundente de fin de semana',
          calories: 590,
          prepTimeMinutes: 40,
        ),
        dinner: Meal(
          name: 'Yogur con frutos secos',
          description: 'Cena ligera',
          calories: 290,
          prepTimeMinutes: 3,
        ),
      ),
      MealDay(
        dayName: 'Domingo',
        breakfast: Meal(
          name: 'Porridge de avena con canela',
          description: 'Desayuno de domingo',
          calories: 360,
          prepTimeMinutes: 12,
        ),
        lunch: Meal(
          name: 'Lentejas con arroz',
          description: 'Plato tradicional español',
          calories: 530,
          prepTimeMinutes: 45,
        ),
        dinner: Meal(
          name: 'Ensalada de queso fresco y manzana',
          description: 'Cena refrescante',
          calories: 300,
          prepTimeMinutes: 10,
        ),
      ),
    ];

    final shoppingList = [
      const ShoppingIngredient(
        ingredientId: 'arroz',
        name: 'Arroz',
        quantity: 1,
        unit: 'kg',
        estimatedPrice: 0.89,
      ),
      const ShoppingIngredient(
        ingredientId: 'pasta',
        name: 'Pasta',
        quantity: 1,
        unit: 'kg',
        estimatedPrice: 1.18,
      ),
      const ShoppingIngredient(
        ingredientId: 'pechuga_pollo',
        name: 'Pechuga de pollo',
        quantity: 1.2,
        unit: 'kg',
        estimatedPrice: 7.98,
      ),
      const ShoppingIngredient(
        ingredientId: 'huevos',
        name: 'Huevos',
        quantity: 18,
        unit: 'uds',
        estimatedPrice: 3.44,
      ),
      const ShoppingIngredient(
        ingredientId: 'avena',
        name: 'Avena',
        quantity: 500,
        unit: 'g',
        estimatedPrice: 0.79,
      ),
      const ShoppingIngredient(
        ingredientId: 'yogur_griego',
        name: 'Yogur griego',
        quantity: 1,
        unit: 'kg',
        estimatedPrice: 2.78,
      ),
      const ShoppingIngredient(
        ingredientId: 'leche',
        name: 'Leche',
        quantity: 2,
        unit: 'L',
        estimatedPrice: 1.58,
      ),
      const ShoppingIngredient(
        ingredientId: 'platano',
        name: 'Plátano',
        quantity: 1.5,
        unit: 'kg',
        estimatedPrice: 2.69,
      ),
      const ShoppingIngredient(
        ingredientId: 'manzana',
        name: 'Manzana',
        quantity: 1,
        unit: 'kg',
        estimatedPrice: 1.59,
      ),
      const ShoppingIngredient(
        ingredientId: 'brocoli',
        name: 'Brócoli',
        quantity: 3,
        unit: 'uds',
        estimatedPrice: 3.57,
      ),
      const ShoppingIngredient(
        ingredientId: 'zanahoria',
        name: 'Zanahoria',
        quantity: 1,
        unit: 'kg',
        estimatedPrice: 0.89,
      ),
      const ShoppingIngredient(
        ingredientId: 'lechuga',
        name: 'Lechuga',
        quantity: 2,
        unit: 'uds',
        estimatedPrice: 1.78,
      ),
      const ShoppingIngredient(
        ingredientId: 'tomate',
        name: 'Tomate',
        quantity: 1.5,
        unit: 'kg',
        estimatedPrice: 2.09,
      ),
      const ShoppingIngredient(
        ingredientId: 'atun',
        name: 'Atún',
        quantity: 3,
        unit: 'latas',
        estimatedPrice: 5.97,
      ),
      const ShoppingIngredient(
        ingredientId: 'lentejas',
        name: 'Lentejas',
        quantity: 500,
        unit: 'g',
        estimatedPrice: 0.89,
      ),
      const ShoppingIngredient(
        ingredientId: 'garbanzos',
        name: 'Garbanzos',
        quantity: 500,
        unit: 'g',
        estimatedPrice: 0.92,
      ),
      const ShoppingIngredient(
        ingredientId: 'pan_integral',
        name: 'Pan integral',
        quantity: 2,
        unit: 'uds',
        estimatedPrice: 2.18,
      ),
      const ShoppingIngredient(
        ingredientId: 'queso_fresco',
        name: 'Queso fresco',
        quantity: 500,
        unit: 'g',
        estimatedPrice: 1.79,
      ),
      const ShoppingIngredient(
        ingredientId: 'aceite_oliva',
        name: 'Aceite de oliva',
        quantity: 1,
        unit: 'L',
        estimatedPrice: 4.79,
      ),
      const ShoppingIngredient(
        ingredientId: 'frutos_secos',
        name: 'Frutos secos',
        quantity: 200,
        unit: 'g',
        estimatedPrice: 2.29,
      ),
    ];

    final estimatedCost = shoppingList.fold<double>(
      0,
      (sum, item) => sum + item.estimatedPrice,
    );

    final comparisons = _buildSupermarketComparisons(shoppingList);

    return MealPlan(
      days: days,
      shoppingList: shoppingList,
      estimatedCost: double.parse(estimatedCost.toStringAsFixed(2)),
      budget: preferences.weeklyBudget,
      supermarketComparisons: comparisons,
    );
  }

  static List<SupermarketComparison> _buildSupermarketComparisons(
    List<ShoppingIngredient> shoppingList,
  ) {
    final totals = <Supermarket, double>{
      for (final s in Supermarket.values) s: 0,
    };

    for (final item in shoppingList) {
      for (final supermarket in Supermarket.values) {
        final products = MockProducts.products
            .where(
              (p) =>
                  p.ingredientId == item.ingredientId &&
                  p.supermarket == supermarket,
            )
            .toList();
        if (products.isNotEmpty) {
          totals[supermarket] = totals[supermarket]! + products.first.price;
        }
      }
    }

    final minTotal = totals.values.reduce((a, b) => a < b ? a : b);

    return Supermarket.values
        .map(
          (s) => SupermarketComparison(
            supermarket: s,
            totalPrice: double.parse(totals[s]!.toStringAsFixed(2)),
            isCheapest: totals[s] == minTotal,
          ),
        )
        .toList()
      ..sort((a, b) => a.totalPrice.compareTo(b.totalPrice));
  }

  static const List<Map<String, String>> previousMenus = [
    {'title': 'Menú equilibrado', 'date': '3-9 Jun 2025', 'cost': '52,40 €'},
    {'title': 'Menú alta proteína', 'date': '27 May - 2 Jun', 'cost': '58,90 €'},
    {'title': 'Menú vegetariano', 'date': '20-26 May', 'cost': '47,20 €'},
  ];

  static const List<Map<String, String>> previousShoppingLists = [
    {'title': 'Compra semana 3 Jun', 'items': '22 productos', 'cost': '52,40 €'},
    {'title': 'Compra semana 27 May', 'items': '24 productos', 'cost': '58,90 €'},
    {'title': 'Compra semana 20 May', 'items': '20 productos', 'cost': '47,20 €'},
  ];
}
