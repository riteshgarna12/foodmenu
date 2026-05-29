import 'package:flutter/material.dart';

import '../screens/cart/cart_screen.dart';
import '../screens/favorites/favorites_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/notifications/notifications_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../widgets/custom_bottom_nav.dart';

class BottomNav extends StatefulWidget {
  final VoidCallback onThemeChanged;

  const BottomNav({
    super.key,
    required this.onThemeChanged,
  });

  @override
  State<BottomNav> createState() =>
      _BottomNavState();
}

class _BottomNavState
    extends State<BottomNav> {
  int currentIndex = 0;

  late List<Widget> pages;

  @override
  void initState() {
    super.initState();

    pages = [
      HomeScreen(
        onThemeChanged:
            widget.onThemeChanged,
      ),

      const FavoritesScreen(),

      const CartScreen(),

      const NotificationsScreen(),

      const ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: pages[currentIndex],

      bottomNavigationBar:
          CustomBottomNav(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}