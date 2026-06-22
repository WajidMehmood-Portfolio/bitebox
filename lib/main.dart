// lib/main.dart

import 'package:bitebox/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // ✅ ADD THIS IMPORT
import 'package:bitebox/core/theme/app_theme.dart';
import 'package:bitebox/core/routes/app_routes.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true, // Set to false in production
      builder: (context) => const ProviderScope( // ✅ WRAP WITH ProviderScope
        child: MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BiteBox',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Follows system theme
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      onGenerateRoute: AppRouter.generateRoute,
      // Device Preview specific
      builder: DevicePreview.appBuilder,
    );
  }
}