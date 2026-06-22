// lib/providers/cart_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';

/// Cart state class
class CartState {
  final List<CartItem> items;
  final double deliveryFee;
  final double taxRate;

  const CartState({
    this.items = const [],
    this.deliveryFee = 2.99,
    this.taxRate = 0.08,
  });

  // Calculate subtotal
  double get subtotal {
    return items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  // Calculate tax
  double get tax {
    return subtotal * taxRate;
  }

  // Check if delivery is free (orders over $30)
  bool get hasFreeDelivery => subtotal >= 30.0;

  // Get delivery fee (free if over $30)
  double get effectiveDeliveryFee => hasFreeDelivery ? 0.0 : deliveryFee;

  // Calculate total
  double get total {
    return subtotal + effectiveDeliveryFee + tax;
  }

  // Get total item count
  int get itemCount {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  // Check if cart is empty
  bool get isEmpty => items.isEmpty;

  // Check if cart is not empty
  bool get isNotEmpty => items.isNotEmpty;

  // Get cart summary
  CartSummary get summary {
    return CartSummary(
      items: items,
      subtotal: subtotal,
      deliveryFee: effectiveDeliveryFee,
      tax: tax,
      discount: 0.0,
      total: total,
    );
  }

  // Create a copy with updated fields
  CartState copyWith({
    List<CartItem>? items,
    double? deliveryFee,
    double? taxRate,
  }) {
    return CartState(
      items: items ?? this.items,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      taxRate: taxRate ?? this.taxRate,
    );
  }
}

/// Cart provider
class CartProvider extends StateNotifier<CartState> {
  CartProvider() : super(const CartState());

  // Add item to cart
  void addItem(CartItem item) {
    // Check if item already exists in cart
    final existingIndex = state.items.indexWhere(
      (existingItem) =>
          existingItem.food.id == item.food.id &&
          existingItem.selectedSize == item.selectedSize &&
          _areListsEqual(existingItem.selectedExtras, item.selectedExtras),
    );

    if (existingIndex != -1) {
      // Update quantity if item exists
      final updatedItems = List<CartItem>.from(state.items);
      final existingItem = updatedItems[existingIndex];
      updatedItems[existingIndex] = existingItem.copyWith(
        quantity: existingItem.quantity + item.quantity,
      );
      state = state.copyWith(items: updatedItems);
    } else {
      // Add new item
      state = state.copyWith(items: [...state.items, item]);
    }
  }

  // Update item quantity
  void updateQuantity(String itemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeItem(itemId);
      return;
    }

    final updatedItems = state.items.map((item) {
      if (item.id == itemId) {
        return item.copyWith(quantity: newQuantity);
      }
      return item;
    }).toList();

    state = state.copyWith(items: updatedItems);
  }

  // Remove item from cart
  void removeItem(String itemId) {
    state = state.copyWith(
      items: state.items.where((item) => item.id != itemId).toList(),
    );
  }

  // Clear all items from cart
  void clearCart() {
    state = const CartState();
  }

  // Update delivery fee
  void setDeliveryFee(double fee) {
    state = state.copyWith(deliveryFee: fee);
  }

  // Update tax rate
  void setTaxRate(double rate) {
    state = state.copyWith(taxRate: rate);
  }

  // Helper method to compare lists
  bool _areListsEqual(List<String>? list1, List<String>? list2) {
    if (list1 == null && list2 == null) return true;
    if (list1 == null || list2 == null) return false;
    if (list1.length != list2.length) return false;
    return list1.toSet().difference(list2.toSet()).isEmpty;
  }
}

/// Cart provider for state management
final cartProvider = StateNotifierProvider<CartProvider, CartState>((ref) {
  return CartProvider();
});

/// Cart item count provider (derived from cart)
final cartItemCountProvider = Provider<int>((ref) {
  final cartState = ref.watch(cartProvider);
  return cartState.itemCount;
});

/// Cart total provider (derived from cart)
final cartTotalProvider = Provider<double>((ref) {
  final cartState = ref.watch(cartProvider);
  return cartState.total;
});

/// Cart subtotal provider (derived from cart)
final cartSubtotalProvider = Provider<double>((ref) {
  final cartState = ref.watch(cartProvider);
  return cartState.subtotal;
});