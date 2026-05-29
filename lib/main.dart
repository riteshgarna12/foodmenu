import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  runApp(const FoodApp());
}

class FoodApp extends StatefulWidget {
  const FoodApp({super.key});

  @override
  State<FoodApp> createState() =>
      _FoodAppState();
}

class _FoodAppState
    extends State<FoodApp> {
  bool isDark = true;

  void toggleTheme() {
    setState(() {
      isDark = !isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: "Foody Bite",

      theme: AppTheme.lightTheme,

      darkTheme: AppTheme.darkTheme,

      themeMode:
          isDark
              ? ThemeMode.dark
              : ThemeMode.light,

      home: SplashScreen(
        onThemeChanged:
            toggleTheme,
      ),
    );
  }
}