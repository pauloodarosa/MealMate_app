import '../models/ingredient.dart';
import '../models/product.dart';

class MockProducts {
  MockProducts._();

  static const List<Ingredient> ingredients = [
    Ingredient(id: 'arroz', name: 'Arroz', category: 'Cereales', icon: '🍚'),
    Ingredient(id: 'pasta', name: 'Pasta', category: 'Cereales', icon: '🍝'),
    Ingredient(
      id: 'pechuga_pollo',
      name: 'Pechuga de pollo',
      category: 'Proteínas',
      icon: '🍗',
    ),
    Ingredient(id: 'huevos', name: 'Huevos', category: 'Proteínas', icon: '🥚'),
    Ingredient(id: 'avena', name: 'Avena', category: 'Cereales', icon: '🌾'),
    Ingredient(
      id: 'yogur_griego',
      name: 'Yogur griego',
      category: 'Lácteos',
      icon: '🥛',
    ),
    Ingredient(id: 'leche', name: 'Leche', category: 'Lácteos', icon: '🥛'),
    Ingredient(id: 'platano', name: 'Plátano', category: 'Frutas', icon: '🍌'),
    Ingredient(id: 'manzana', name: 'Manzana', category: 'Frutas', icon: '🍎'),
    Ingredient(
      id: 'brocoli',
      name: 'Brócoli',
      category: 'Verduras',
      icon: '🥦',
    ),
    Ingredient(
      id: 'zanahoria',
      name: 'Zanahoria',
      category: 'Verduras',
      icon: '🥕',
    ),
    Ingredient(
      id: 'lechuga',
      name: 'Lechuga',
      category: 'Verduras',
      icon: '🥬',
    ),
    Ingredient(id: 'tomate', name: 'Tomate', category: 'Verduras', icon: '🍅'),
    Ingredient(id: 'atun', name: 'Atún', category: 'Proteínas', icon: '🐟'),
    Ingredient(
      id: 'lentejas',
      name: 'Lentejas',
      category: 'Legumbres',
      icon: '🫘',
    ),
    Ingredient(
      id: 'garbanzos',
      name: 'Garbanzos',
      category: 'Legumbres',
      icon: '🫘',
    ),
    Ingredient(
      id: 'pan_integral',
      name: 'Pan integral',
      category: 'Panadería',
      icon: '🍞',
    ),
    Ingredient(
      id: 'queso_fresco',
      name: 'Queso fresco',
      category: 'Lácteos',
      icon: '🧀',
    ),
    Ingredient(
      id: 'aceite_oliva',
      name: 'Aceite de oliva',
      category: 'Despensa',
      icon: '🫒',
    ),
    Ingredient(
      id: 'frutos_secos',
      name: 'Frutos secos',
      category: 'Despensa',
      icon: '🥜',
    ),
  ];

  static final List<Product> products = [
    // Arroz
    _p('arroz_mercadona', 'arroz', Supermarket.mercadona, 'Arroz largo Hacendado 1kg', 0.95, 'kg', 0.95),
    _p('arroz_carrefour', 'arroz', Supermarket.carrefour, 'Arroz largo Carrefour 1kg', 1.05, 'kg', 1.05),
    _p('arroz_lidl', 'arroz', Supermarket.lidl, 'Arroz largo Lidl 1kg', 0.89, 'kg', 0.89),
    _p('arroz_aldi', 'arroz', Supermarket.aldi, 'Arroz largo Aldi 1kg', 0.92, 'kg', 0.92),
    _p('arroz_dia', 'arroz', Supermarket.dia, 'Arroz largo DIA 1kg', 0.99, 'kg', 0.99),
    // Pasta
    _p('pasta_mercadona', 'pasta', Supermarket.mercadona, 'Espagueti Hacendado 500g', 0.65, '500g', 1.30),
    _p('pasta_carrefour', 'pasta', Supermarket.carrefour, 'Espagueti Carrefour 500g', 0.75, '500g', 1.50),
    _p('pasta_lidl', 'pasta', Supermarket.lidl, 'Espagueti Lidl 500g', 0.59, '500g', 1.18),
    _p('pasta_aldi', 'pasta', Supermarket.aldi, 'Espagueti Aldi 500g', 0.62, '500g', 1.24),
    _p('pasta_dia', 'pasta', Supermarket.dia, 'Espagueti DIA 500g', 0.69, '500g', 1.38),
    // Pechuga de pollo
    _p('pollo_mercadona', 'pechuga_pollo', Supermarket.mercadona, 'Pechuga pollo bandeja 600g', 4.20, '600g', 7.00),
    _p('pollo_carrefour', 'pechuga_pollo', Supermarket.carrefour, 'Pechuga pollo bandeja 600g', 4.50, '600g', 7.50),
    _p('pollo_lidl', 'pechuga_pollo', Supermarket.lidl, 'Pechuga pollo bandeja 600g', 3.99, '600g', 6.65),
    _p('pollo_aldi', 'pechuga_pollo', Supermarket.aldi, 'Pechuga pollo bandeja 600g', 4.10, '600g', 6.83),
    _p('pollo_dia', 'pechuga_pollo', Supermarket.dia, 'Pechuga pollo bandeja 600g', 4.35, '600g', 7.25),
    // Huevos
    _p('huevos_mercadona', 'huevos', Supermarket.mercadona, 'Huevos L 12 uds', 2.45, '12 uds', 0.20),
    _p('huevos_carrefour', 'huevos', Supermarket.carrefour, 'Huevos L 12 uds', 2.65, '12 uds', 0.22),
    _p('huevos_lidl', 'huevos', Supermarket.lidl, 'Huevos L 12 uds', 2.29, '12 uds', 0.19),
    _p('huevos_aldi', 'huevos', Supermarket.aldi, 'Huevos L 12 uds', 2.39, '12 uds', 0.20),
    _p('huevos_dia', 'huevos', Supermarket.dia, 'Huevos L 12 uds', 2.55, '12 uds', 0.21),
    // Avena
    _p('avena_mercadona', 'avena', Supermarket.mercadona, 'Copos avena Hacendado 500g', 0.85, '500g', 1.70),
    _p('avena_carrefour', 'avena', Supermarket.carrefour, 'Copos avena 500g', 0.95, '500g', 1.90),
    _p('avena_lidl', 'avena', Supermarket.lidl, 'Copos avena 500g', 0.79, '500g', 1.58),
    _p('avena_aldi', 'avena', Supermarket.aldi, 'Copos avena 500g', 0.82, '500g', 1.64),
    _p('avena_dia', 'avena', Supermarket.dia, 'Copos avena 500g', 0.89, '500g', 1.78),
    // Yogur griego
    _p('yogur_mercadona', 'yogur_griego', Supermarket.mercadona, 'Yogur griego natural 4x125g', 1.45, '500g', 2.90),
    _p('yogur_carrefour', 'yogur_griego', Supermarket.carrefour, 'Yogur griego natural 4x125g', 1.65, '500g', 3.30),
    _p('yogur_lidl', 'yogur_griego', Supermarket.lidl, 'Yogur griego natural 4x125g', 1.39, '500g', 2.78),
    _p('yogur_aldi', 'yogur_griego', Supermarket.aldi, 'Yogur griego natural 4x125g', 1.42, '500g', 2.84),
    _p('yogur_dia', 'yogur_griego', Supermarket.dia, 'Yogur griego natural 4x125g', 1.55, '500g', 3.10),
    // Leche
    _p('leche_mercadona', 'leche', Supermarket.mercadona, 'Leche entera Hacendado 1L', 0.85, 'L', 0.85),
    _p('leche_carrefour', 'leche', Supermarket.carrefour, 'Leche entera 1L', 0.95, 'L', 0.95),
    _p('leche_lidl', 'leche', Supermarket.lidl, 'Leche entera 1L', 0.79, 'L', 0.79),
    _p('leche_aldi', 'leche', Supermarket.aldi, 'Leche entera 1L', 0.82, 'L', 0.82),
    _p('leche_dia', 'leche', Supermarket.dia, 'Leche entera 1L', 0.89, 'L', 0.89),
    // Plátano
    _p('platano_mercadona', 'platano', Supermarket.mercadona, 'Plátano de Canarias kg', 1.89, 'kg', 1.89),
    _p('platano_carrefour', 'platano', Supermarket.carrefour, 'Plátano kg', 1.99, 'kg', 1.99),
    _p('platano_lidl', 'platano', Supermarket.lidl, 'Plátano kg', 1.79, 'kg', 1.79),
    _p('platano_aldi', 'platano', Supermarket.aldi, 'Plátano kg', 1.85, 'kg', 1.85),
    _p('platano_dia', 'platano', Supermarket.dia, 'Plátano kg', 1.95, 'kg', 1.95),
    // Manzana
    _p('manzana_mercadona', 'manzana', Supermarket.mercadona, 'Manzana Golden kg', 1.69, 'kg', 1.69),
    _p('manzana_carrefour', 'manzana', Supermarket.carrefour, 'Manzana Golden kg', 1.79, 'kg', 1.79),
    _p('manzana_lidl', 'manzana', Supermarket.lidl, 'Manzana Golden kg', 1.59, 'kg', 1.59),
    _p('manzana_aldi', 'manzana', Supermarket.aldi, 'Manzana Golden kg', 1.65, 'kg', 1.65),
    _p('manzana_dia', 'manzana', Supermarket.dia, 'Manzana Golden kg', 1.75, 'kg', 1.75),
    // Brócoli
    _p('brocoli_mercadona', 'brocoli', Supermarket.mercadona, 'Brócoli unidad', 1.29, 'ud', 1.29),
    _p('brocoli_carrefour', 'brocoli', Supermarket.carrefour, 'Brócoli unidad', 1.39, 'ud', 1.39),
    _p('brocoli_lidl', 'brocoli', Supermarket.lidl, 'Brócoli unidad', 1.19, 'ud', 1.19),
    _p('brocoli_aldi', 'brocoli', Supermarket.aldi, 'Brócoli unidad', 1.25, 'ud', 1.25),
    _p('brocoli_dia', 'brocoli', Supermarket.dia, 'Brócoli unidad', 1.35, 'ud', 1.35),
    // Zanahoria
    _p('zanahoria_mercadona', 'zanahoria', Supermarket.mercadona, 'Zanahoria kg', 0.99, 'kg', 0.99),
    _p('zanahoria_carrefour', 'zanahoria', Supermarket.carrefour, 'Zanahoria kg', 1.09, 'kg', 1.09),
    _p('zanahoria_lidl', 'zanahoria', Supermarket.lidl, 'Zanahoria kg', 0.89, 'kg', 0.89),
    _p('zanahoria_aldi', 'zanahoria', Supermarket.aldi, 'Zanahoria kg', 0.95, 'kg', 0.95),
    _p('zanahoria_dia', 'zanahoria', Supermarket.dia, 'Zanahoria kg', 1.05, 'kg', 1.05),
    // Lechuga
    _p('lechuga_mercadona', 'lechuga', Supermarket.mercadona, 'Lechuga iceberg', 0.99, 'ud', 0.99),
    _p('lechuga_carrefour', 'lechuga', Supermarket.carrefour, 'Lechuga iceberg', 1.09, 'ud', 1.09),
    _p('lechuga_lidl', 'lechuga', Supermarket.lidl, 'Lechuga iceberg', 0.89, 'ud', 0.89),
    _p('lechuga_aldi', 'lechuga', Supermarket.aldi, 'Lechuga iceberg', 0.95, 'ud', 0.95),
    _p('lechuga_dia', 'lechuga', Supermarket.dia, 'Lechuga iceberg', 1.05, 'ud', 1.05),
    // Tomate
    _p('tomate_mercadona', 'tomate', Supermarket.mercadona, 'Tomate pera kg', 1.49, 'kg', 1.49),
    _p('tomate_carrefour', 'tomate', Supermarket.carrefour, 'Tomate pera kg', 1.59, 'kg', 1.59),
    _p('tomate_lidl', 'tomate', Supermarket.lidl, 'Tomate pera kg', 1.39, 'kg', 1.39),
    _p('tomate_aldi', 'tomate', Supermarket.aldi, 'Tomate pera kg', 1.45, 'kg', 1.45),
    _p('tomate_dia', 'tomate', Supermarket.dia, 'Tomate pera kg', 1.55, 'kg', 1.55),
    // Atún
    _p('atun_mercadona', 'atun', Supermarket.mercadona, 'Atún claro aceite 3x80g', 2.15, '240g', 8.96),
    _p('atun_carrefour', 'atun', Supermarket.carrefour, 'Atún claro aceite 3x80g', 2.35, '240g', 9.79),
    _p('atun_lidl', 'atun', Supermarket.lidl, 'Atún claro aceite 3x80g', 1.99, '240g', 8.29),
    _p('atun_aldi', 'atun', Supermarket.aldi, 'Atún claro aceite 3x80g', 2.09, '240g', 8.71),
    _p('atun_dia', 'atun', Supermarket.dia, 'Atún claro aceite 3x80g', 2.25, '240g', 9.38),
    // Lentejas
    _p('lentejas_mercadona', 'lentejas', Supermarket.mercadona, 'Lentejas pardinas 500g', 0.95, '500g', 1.90),
    _p('lentejas_carrefour', 'lentejas', Supermarket.carrefour, 'Lentejas pardinas 500g', 1.05, '500g', 2.10),
    _p('lentejas_lidl', 'lentejas', Supermarket.lidl, 'Lentejas pardinas 500g', 0.89, '500g', 1.78),
    _p('lentejas_aldi', 'lentejas', Supermarket.aldi, 'Lentejas pardinas 500g', 0.92, '500g', 1.84),
    _p('lentejas_dia', 'lentejas', Supermarket.dia, 'Lentejas pardinas 500g', 0.99, '500g', 1.98),
    // Garbanzos
    _p('garbanzos_mercadona', 'garbanzos', Supermarket.mercadona, 'Garbanzos 500g', 0.99, '500g', 1.98),
    _p('garbanzos_carrefour', 'garbanzos', Supermarket.carrefour, 'Garbanzos 500g', 1.09, '500g', 2.18),
    _p('garbanzos_lidl', 'garbanzos', Supermarket.lidl, 'Garbanzos 500g', 0.92, '500g', 1.84),
    _p('garbanzos_aldi', 'garbanzos', Supermarket.aldi, 'Garbanzos 500g', 0.95, '500g', 1.90),
    _p('garbanzos_dia', 'garbanzos', Supermarket.dia, 'Garbanzos 500g', 1.02, '500g', 2.04),
    // Pan integral
    _p('pan_mercadona', 'pan_integral', Supermarket.mercadona, 'Pan integral 400g', 1.15, '400g', 2.88),
    _p('pan_carrefour', 'pan_integral', Supermarket.carrefour, 'Pan integral 400g', 1.25, '400g', 3.13),
    _p('pan_lidl', 'pan_integral', Supermarket.lidl, 'Pan integral 400g', 1.09, '400g', 2.73),
    _p('pan_aldi', 'pan_integral', Supermarket.aldi, 'Pan integral 400g', 1.12, '400g', 2.80),
    _p('pan_dia', 'pan_integral', Supermarket.dia, 'Pan integral 400g', 1.19, '400g', 2.98),
    // Queso fresco
    _p('queso_mercadona', 'queso_fresco', Supermarket.mercadona, 'Queso fresco batido 500g', 1.85, '500g', 3.70),
    _p('queso_carrefour', 'queso_fresco', Supermarket.carrefour, 'Queso fresco batido 500g', 2.05, '500g', 4.10),
    _p('queso_lidl', 'queso_fresco', Supermarket.lidl, 'Queso fresco batido 500g', 1.79, '500g', 3.58),
    _p('queso_aldi', 'queso_fresco', Supermarket.aldi, 'Queso fresco batido 500g', 1.82, '500g', 3.64),
    _p('queso_dia', 'queso_fresco', Supermarket.dia, 'Queso fresco batido 500g', 1.95, '500g', 3.90),
    // Aceite de oliva
    _p('aceite_mercadona', 'aceite_oliva', Supermarket.mercadona, 'Aceite oliva virgen 1L', 4.95, 'L', 4.95),
    _p('aceite_carrefour', 'aceite_oliva', Supermarket.carrefour, 'Aceite oliva virgen 1L', 5.45, 'L', 5.45),
    _p('aceite_lidl', 'aceite_oliva', Supermarket.lidl, 'Aceite oliva virgen 1L', 4.79, 'L', 4.79),
    _p('aceite_aldi', 'aceite_oliva', Supermarket.aldi, 'Aceite oliva virgen 1L', 4.89, 'L', 4.89),
    _p('aceite_dia', 'aceite_oliva', Supermarket.dia, 'Aceite oliva virgen 1L', 5.15, 'L', 5.15),
    // Frutos secos
    _p('frutos_mercadona', 'frutos_secos', Supermarket.mercadona, 'Mix frutos secos 200g', 2.45, '200g', 12.25),
    _p('frutos_carrefour', 'frutos_secos', Supermarket.carrefour, 'Mix frutos secos 200g', 2.65, '200g', 13.25),
    _p('frutos_lidl', 'frutos_secos', Supermarket.lidl, 'Mix frutos secos 200g', 2.29, '200g', 11.45),
    _p('frutos_aldi', 'frutos_secos', Supermarket.aldi, 'Mix frutos secos 200g', 2.35, '200g', 11.75),
    _p('frutos_dia', 'frutos_secos', Supermarket.dia, 'Mix frutos secos 200g', 2.55, '200g', 12.75),
  ];

  static Product _p(
    String id,
    String ingredientId,
    Supermarket supermarket,
    String name,
    double price,
    String unit,
    double pricePerUnit,
  ) {
    return Product(
      id: id,
      ingredientId: ingredientId,
      supermarket: supermarket,
      name: name,
      price: price,
      unit: unit,
      pricePerUnit: pricePerUnit,
    );
  }

  static List<Product> productsForIngredient(String ingredientId) {
    return products.where((p) => p.ingredientId == ingredientId).toList()
      ..sort((a, b) => a.price.compareTo(b.price));
  }

  static Ingredient? ingredientById(String id) {
    try {
      return ingredients.firstWhere((i) => i.id == id);
    } catch (_) {
      return null;
    }
  }
}
