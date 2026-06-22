// lib/models/cart_item_model.dart

import 'food_model.dart';

/// Cart item model - represents an item in the cart
class CartItem {
  final String id;
  final Food food;
  int quantity;
  final String selectedSize;
  final List<String> selectedExtras;
  final Map<String, double> customizations;
  final String? specialInstructions;

  CartItem({
    required this.id,
    required this.food,
    required this.quantity,
    required this.selectedSize,
    required this.selectedExtras,
    this.customizations = const {},
    this.specialInstructions,
  });

  /// Calculate total price for this item
  double get totalPrice {
    double basePrice = food.finalPrice;
    // Add extras cost
    double extrasCost = 0;
    // You can define extra costs in a separate config
    return (basePrice + extrasCost) * quantity;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'foodId': food.id,
      'quantity': quantity,
      'selectedSize': selectedSize,
      'selectedExtras': selectedExtras,
      'customizations': customizations,
      'specialInstructions': specialInstructions,
      'totalPrice': totalPrice,
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json, Food food) {
    return CartItem(
      id: json['id'],
      food: food,
      quantity: json['quantity'],
      selectedSize: json['selectedSize'],
      selectedExtras: List<String>.from(json['selectedExtras']),
      customizations: Map<String, double>.from(json['customizations'] ?? {}),
      specialInstructions: json['specialInstructions'],
    );
  }

  CartItem copyWith({
    String? id,
    Food? food,
    int? quantity,
    String? selectedSize,
    List<String>? selectedExtras,
    Map<String, double>? customizations,
    String? specialInstructions,
  }) {
    return CartItem(
      id: id ?? this.id,
      food: food ?? this.food,
      quantity: quantity ?? this.quantity,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedExtras: selectedExtras ?? this.selectedExtras,
      customizations: customizations ?? this.customizations,
      specialInstructions: specialInstructions ?? this.specialInstructions,
    );
  }
}

/// Cart summary model
class CartSummary {
  final List<CartItem> items;
  final double subtotal;
  final double deliveryFee;
  final double tax;
  final double discount;
  final double total;

  CartSummary({
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.tax,
    required this.discount,
    required this.total,
  });

  factory CartSummary.fromItems(List<CartItem> items, {
    double deliveryFee = 2.99,
    double taxRate = 0.08,
    double discount = 0,
  }) {
    final subtotal = items.fold(0.0, (sum, item) => sum + item.totalPrice);
    final tax = subtotal * taxRate;
    final total = subtotal + deliveryFee + tax - discount;

    return CartSummary(
      items: items,
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      tax: tax,
      discount: discount,
      total: total,
    );
  }

  int get itemCount {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  bool get hasFreeDelivery => subtotal >= 30.0;
}