import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedSearchBar
    extends StatelessWidget {
  const AnimatedSearchBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 65,

      decoration: BoxDecoration(
        color:
            Theme.of(context).cardColor,

        borderRadius:
            BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(
              0.05,
            ),

            blurRadius: 18,
          ),
        ],
      ),

      child: TextField(
        decoration: InputDecoration(
          border: InputBorder.none,

          hintText:
              "Search food, restaurants...",

          prefixIcon: const Icon(
            Icons.search,
          ),

          suffixIcon: Container(
            margin:
                const EdgeInsets.all(8),

            decoration: BoxDecoration(
              gradient:
                  const LinearGradient(
                colors: [
                  Color(0xff6C63FF),
                  Color(0xff8E85FF),
                ],
              ),

              borderRadius:
                  BorderRadius.circular(
                16,
              ),
            ),

            child: const Icon(
              Icons.tune,
              color: Colors.white,
            ),
          ),
        ),
      ),
    )
        .animate()
        .fade(duration: 500.ms)
        .moveY(begin: -20);
  }
}