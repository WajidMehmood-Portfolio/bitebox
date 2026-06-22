// lib/providers/user_provider.dart

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';

/// User state class
class UserState {
  final User? user;
  final bool isLoading;
  final bool isAuthenticated;
  final String? error;

  const UserState({
    this.user,
    this.isLoading = false,
    this.isAuthenticated = false,
    this.error,
  });

  // Get user name
  String get userName => user?.name ?? 'Guest';

  // Get user email
  String get userEmail => user?.email ?? '';

  // Get user avatar
  String get userAvatar => user?.profileImageUrl ?? '';

  // Get user initials
  String get userInitials => user?.initials ?? 'G';

  // Get loyalty points
  int get loyaltyPoints => user?.loyaltyPoints ?? 0;

  // Get total orders
  int get totalOrders => user?.totalOrders ?? 0;

  // Check if user is guest
  bool get isGuest => user?.isGuest ?? true;

  // Create a copy with updated fields
  UserState copyWith({
    User? user,
    bool? isLoading,
    bool? isAuthenticated,
    String? error,
  }) {
    return UserState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      error: error ?? this.error,
    );
  }
}

/// User provider
class UserProvider extends StateNotifier<UserState> {
  UserProvider() : super(const UserState());

  // Login user
  Future<void> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Create mock user
      final user = User(
        id: 'user_1',
        name: 'John Doe',
        email: email,
        phoneNumber: '+1 234 567 8900',
        profileImageUrl: 'assets/images/profile_avatar.jpg',
        addresses: ['123 Main St, New York'],
        isGuest: false,
        isVerified: true,
        loyaltyPoints: 250,
        joinedAt: DateTime.now().subtract(const Duration(days: 30)),
        lastLogin: DateTime.now(),
        preferences: {
          'totalOrders': 24,
          'darkMode': false,
          'notifications': true,
        },
      );

      state = state.copyWith(
        user: user,
        isAuthenticated: true,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      rethrow;
    }
  }

  // Register user
  Future<void> register(String name, String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Create mock user
      final user = User(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        email: email,
        phoneNumber: '',
        profileImageUrl: '',
        addresses: [],
        isGuest: false,
        isVerified: false,
        loyaltyPoints: 100, // Welcome bonus
        joinedAt: DateTime.now(),
        lastLogin: DateTime.now(),
        preferences: {
          'totalOrders': 0,
          'darkMode': false,
          'notifications': true,
        },
      );

      state = state.copyWith(
        user: user,
        isAuthenticated: true,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      rethrow;
    }
  }

  // Guest checkout
  void guestCheckout() {
    final guestUser = User(
      id: 'guest_${DateTime.now().millisecondsSinceEpoch}',
      name: 'Guest User',
      email: 'guest@bitebox.com',
      phoneNumber: '',
      profileImageUrl: '',
      addresses: [],
      isGuest: true,
      isVerified: false,
      loyaltyPoints: 0,
      joinedAt: DateTime.now(),
      lastLogin: DateTime.now(),
      preferences: {
        'totalOrders': 0,
        'darkMode': false,
        'notifications': false,
      },
    );

    state = state.copyWith(
      user: guestUser,
      isAuthenticated: true,
      isLoading: false,
    );
  }

  // Google Sign In
  Future<void> signInWithGoogle() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Create mock user
      final user = User(
        id: 'google_user_1',
        name: 'Google User',
        email: 'google.user@gmail.com',
        phoneNumber: '+1 234 567 8901',
        profileImageUrl: '',
        addresses: [],
        isGuest: false,
        isVerified: true,
        loyaltyPoints: 100,
        joinedAt: DateTime.now().subtract(const Duration(days: 7)),
        lastLogin: DateTime.now(),
        preferences: {
          'totalOrders': 3,
          'darkMode': false,
          'notifications': true,
        },
      );

      state = state.copyWith(
        user: user,
        isAuthenticated: true,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      rethrow;
    }
  }

  // Logout user
  void logout() {
    state = const UserState();
  }

  // Update user profile
  void updateUser(User updatedUser) {
    state = state.copyWith(user: updatedUser);
  }

  // Update user preferences
  void updatePreferences(Map<String, dynamic> preferences) {
    if (state.user != null) {
      final updatedUser = state.user!.copyWith(
        preferences: preferences,
      );
      state = state.copyWith(user: updatedUser);
    }
  }

  // Add loyalty points
  void addLoyaltyPoints(int points) {
    if (state.user != null) {
      final updatedUser = state.user!.copyWith(
        loyaltyPoints: state.user!.loyaltyPoints + points,
      );
      state = state.copyWith(user: updatedUser);
    }
  }

  // Add address to user
  void addAddress(String address) {
    if (state.user != null) {
      final updatedAddresses = [...state.user!.addresses, address];
      final updatedUser = state.user!.copyWith(
        addresses: updatedAddresses,
      );
      state = state.copyWith(user: updatedUser);
    }
  }

  // Remove address from user
  void removeAddress(String address) {
    if (state.user != null) {
      final updatedAddresses = state.user!.addresses
          .where((addr) => addr != address)
          .toList();
      final updatedUser = state.user!.copyWith(
        addresses: updatedAddresses,
      );
      state = state.copyWith(user: updatedUser);
    }
  }
}

/// User provider for state management
final userProvider = StateNotifierProvider<UserProvider, UserState>((ref) {
  return UserProvider();
});

/// Is authenticated provider (derived from user)
final isAuthenticatedProvider = Provider<bool>((ref) {
  final userState = ref.watch(userProvider);
  return userState.isAuthenticated;
});

/// User name provider (derived from user)
final userNameProvider = Provider<String>((ref) {
  final userState = ref.watch(userProvider);
  return userState.userName;
});

/// User initials provider (derived from user)
final userInitialsProvider = Provider<String>((ref) {
  final userState = ref.watch(userProvider);
  return userState.userInitials;
});

/// Loyalty points provider (derived from user)
final loyaltyPointsProvider = Provider<int>((ref) {
  final userState = ref.watch(userProvider);
  return userState.loyaltyPoints;
});