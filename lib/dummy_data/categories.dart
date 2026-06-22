// lib/dummy_data/categories.dart

import '../models/models.dart';

/// Dummy category data
final List<Category> dummyCategories = [
  Category(
    id: 'burger',
    name: 'Burgers',
    iconUrl: 'assets/images/categories/category_burgers.png',
    imageUrl: 'assets/images/categories/category_burgers.png',
    description: 'Juicy burgers and sandwiches',
    colorHex: '#FF6B35',
    itemCount: 8,
    isPopular: true,
    subCategories: [],
  ),
  Category(
    id: 'pizza',
    name: 'Pizza',
    iconUrl: 'assets/images/categories/category_pizza.png',
    imageUrl: 'assets/images/categories/category_pizza.png',
    description: 'Delicious pizzas with various toppings',
    colorHex: '#E74C3C',
    itemCount: 12,
    isPopular: true,
    subCategories: [],
  ),
  Category(
    id: 'wrap',
    name: 'Wraps',
    iconUrl: 'assets/images/categories/category_wraps.png',
    imageUrl: 'assets/images/categories/category_wraps.png',
    description: 'Fresh and healthy wraps',
    colorHex: '#2ECC71',
    itemCount: 6,
    isPopular: true,
    subCategories: [],
  ),
  Category(
    id: 'drinks',
    name: 'Drinks',
    iconUrl: 'assets/images/categories/category_drinks.png',
    imageUrl: 'assets/images/categories/category_drinks.png',
    description: 'Refreshing beverages and shakes',
    colorHex: '#3498DB',
    itemCount: 10,
    isPopular: false,
    subCategories: [],
  ),
  Category(
    id: 'dessert',
    name: 'Desserts',
    iconUrl: 'assets/images/categories/category_desserts.png',
    imageUrl: 'assets/images/categories/category_desserts.png',
    description: 'Sweet treats and desserts',
    colorHex: '#9B59B6',
    itemCount: 7,
    isPopular: false,
    subCategories: [],
  ),
  Category(
    id: 'sides',
    name: 'Sides',
    iconUrl: 'assets/images/categories/category_sides.png',
    imageUrl: 'assets/images/categories/category_sides.png',
    description: 'Perfect sides to complement your meal',
    colorHex: '#E67E22',
    itemCount: 9,
    isPopular: false,
    subCategories: [],
  ),
];

/// Get category by id
Category? getCategoryById(String id) {
  try {
    return dummyCategories.firstWhere((category) => category.id == id);
  } catch (e) {
    return null;
  }
}

/// Get popular categories
List<Category> getPopularCategories() {
  return dummyCategories.where((category) => category.isPopular).toList();
}