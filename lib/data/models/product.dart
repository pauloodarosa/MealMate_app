enum Supermarket {
  mercadona('Mercadona'),
  carrefour('Carrefour'),
  lidl('Lidl'),
  aldi('Aldi'),
  dia('DIA');

  const Supermarket(this.label);
  final String label;
}

class Product {
  const Product({
    required this.id,
    required this.ingredientId,
    required this.supermarket,
    required this.name,
    required this.price,
    required this.unit,
    required this.pricePerUnit,
  });

  final String id;
  final String ingredientId;
  final Supermarket supermarket;
  final String name;
  final double price;
  final String unit;
  final double pricePerUnit;
}
