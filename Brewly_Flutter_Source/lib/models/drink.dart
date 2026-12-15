class Drink {
  const Drink({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.emoji,
  });

  final String id;
  final String name;
  final String description;
  final String price;
  final String category;
  final String emoji;
}

const List<Drink> sampleDrinks = [
  Drink(
    id: 'cappuccino',
    name: 'Cappuccino',
    description: 'Rich and creamy',
    price: '\$3.50',
    category: 'Coffee',
    emoji: '☕',
  ),
  Drink(
    id: 'iced-latte',
    name: 'Iced Latte',
    description: 'Chilled and smooth',
    price: '\$4.00',
    category: 'Cold',
    emoji: '🥤',
  ),
  Drink(
    id: 'mocha',
    name: 'Mocha',
    description: 'Chocolate and coffee',
    price: '\$4.50',
    category: 'Coffee',
    emoji: '🍫',
  ),
  Drink(
    id: 'matcha',
    name: 'Matcha Tea',
    description: 'Fresh and calming',
    price: '\$3.75',
    category: 'Tea',
    emoji: '🍵',
  ),
];
