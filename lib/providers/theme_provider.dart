// lib/providers/theme_provider.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/theme/app_theme.dart';

/// Theme state class
class ThemeState {
  final ThemeMode themeMode;
  final bool isDarkMode;
  final String darkStyle;

  const ThemeState({
    this.themeMode = ThemeMode.system,
    this.isDarkMode = false,
    this.darkStyle = 'Tokyo Night',
  });

  // Create a copy with updated fields
  ThemeState copyWith({
    ThemeMode? themeMode,
    bool? isDarkMode,
    String? darkStyle,
  }) {
    return ThemeState(
      themeMode: themeMode ?? this.themeMode,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      darkStyle: darkStyle ?? this.darkStyle,
    );
  }

  // Get the current theme data
  ThemeData getThemeData() {
    switch (themeMode) {
      case ThemeMode.light:
        return AppTheme.lightTheme;
      case ThemeMode.dark:
        return AppTheme.darkTheme;
      case ThemeMode.system:
        return AppTheme.lightTheme;
    }
  }
}

/// Theme provider
class ThemeProvider extends StateNotifier<ThemeState> {
  ThemeProvider() : super(const ThemeState());

  // Set light theme
  void setLightTheme() {
    state = state.copyWith(
      themeMode: ThemeMode.light,
      isDarkMode: false,
    );
  }

  // Set dark theme
  void setDarkTheme() {
    state = state.copyWith(
      themeMode: ThemeMode.dark,
      isDarkMode: true,
    );
  }

  // Set system theme
  void setSystemTheme() {
    state = state.copyWith(
      themeMode: ThemeMode.system,
      isDarkMode: false,
    );
  }

  // Toggle theme
  void toggleTheme() {
    if (state.themeMode == ThemeMode.light) {
      setDarkTheme();
    } else if (state.themeMode == ThemeMode.dark) {
      setLightTheme();
    } else {
      // If system, default to light
      setLightTheme();
    }
  }

  // Set dark style
  void setDarkStyle(String style) {
    state = state.copyWith(darkStyle: style);
  }

  // Check if dark mode is active
  bool isDarkModeActive() {
    return state.themeMode == ThemeMode.dark ||
        (state.themeMode == ThemeMode.system &&
            WidgetsBinding.instance.platformDispatcher.platformBrightness ==
                Brightness.dark);
  }
}

/// Theme provider for state management
final themeProvider = StateNotifierProvider<ThemeProvider, ThemeState>((ref) {
  return ThemeProvider();
});

/// Is dark mode active provider
final isDarkModeProvider = Provider<bool>((ref) {
  final themeState = ref.watch(themeProvider);
  return themeState.isDarkMode || themeState.themeMode == ThemeMode.dark;
});