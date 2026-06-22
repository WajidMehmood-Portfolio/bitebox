// lib/providers/favorite_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';

/// Favorite state class
class FavoriteState {
  final List<String> favoriteIds;

  const FavoriteState({
    this.favoriteIds = const [],
  });

  // Check if a food is favorite
  bool isFavorite(String foodId) {
    return favoriteIds.contains(foodId);
  }

  // Get favorite count
  int get count => favoriteIds.length;

  // Check if favorites is empty
  bool get isEmpty => favoriteIds.isEmpty;

  // Check if favorites is not empty
  bool get isNotEmpty => favoriteIds.isNotEmpty;

  // Create a copy with updated fields
  FavoriteState copyWith({
    List<String>? favoriteIds,
  }) {
    return FavoriteState(
      favoriteIds: favoriteIds ?? this.favoriteIds,
    );
  }
}

/// Favorite provider
class FavoriteProvider extends StateNotifier<FavoriteState> {
  FavoriteProvider() : super(const FavoriteState());

  // Toggle favorite status
  void toggleFavorite(String foodId) {
    if (state.isFavorite(foodId)) {
      removeFavorite(foodId);
    } else {
      addFavorite(foodId);
    }
  }

  // Add to favorites
  void addFavorite(String foodId) {
    if (!state.isFavorite(foodId)) {
      state = state.copyWith(
        favoriteIds: [...state.favoriteIds, foodId],
      );
    }
  }

  // Remove from favorites
  void removeFavorite(String foodId) {
    state = state.copyWith(
      favoriteIds: state.favoriteIds.where((id) => id != foodId).toList(),
    );
  }

  // Clear all favorites
  void clearFavorites() {
    state = const FavoriteState();
  }

  // Check if food is favorite
  bool isFavorite(String foodId) {
    return state.isFavorite(foodId);
  }

  // Get favorite food list (requires food provider)
  List<Food> getFavoriteFoods(List<Food> allFoods) {
    return allFoods.where((food) => state.isFavorite(food.id)).toList();
  }
}

/// Favorite provider for state management
final favoriteProvider = StateNotifierProvider<FavoriteProvider, FavoriteState>((ref) {
  return FavoriteProvider();
});

/// Favorite status provider for a specific food
final favoriteStatusProvider = Provider.family<bool, String>((ref, foodId) {
  final favoriteState = ref.watch(favoriteProvider);
  return favoriteState.isFavorite(foodId);
});

/// Favorite count provider
final favoriteCountProvider = Provider<int>((ref) {
  final favoriteState = ref.watch(favoriteProvider);
  return favoriteState.count;
});