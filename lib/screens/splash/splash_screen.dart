import 'dart:async';

import 'package:flutter/material.dart';

import '../../navigation/bottom_nav.dart';

class SplashScreen
    extends StatefulWidget {
  final VoidCallback onThemeChanged;

  const SplashScreen({
    super.key,
    required this.onThemeChanged,
  });

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 3),
      () {
        Navigator.pushReplacement(
          context,

          MaterialPageRoute(
            builder: (_) => BottomNav(
              onThemeChanged:
                  widget.onThemeChanged,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff6C63FF),
              Color(0xff8E85FF),
            ],
          ),
        ),

        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [
            Container(
              padding:
                  const EdgeInsets.all(
                30,
              ),

              decoration:
                  const BoxDecoration(
                color: Colors.white,

                shape: BoxShape.circle,
              ),

              child: const Icon(
                Icons.fastfood,
                size: 70,
                color: Color(0xff6C63FF),
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              "Foody Bite",
              style: TextStyle(
                color: Colors.white,
                fontSize: 42,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "Delicious food delivered fast",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 60),

            const CircularProgressIndicator(
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}