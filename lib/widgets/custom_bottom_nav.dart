import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),

      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 18,
      ),

      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,

        borderRadius:
            BorderRadius.circular(30),

        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withOpacity(
              0.08,
            ),

            blurRadius: 20,
          ),
        ],
      ),

      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [
          navItem(
            Icons.home_rounded,
            0,
          ),

          navItem(
            Icons.favorite_rounded,
            1,
          ),

          GestureDetector(
            onTap: () => onTap(2),

            child: Container(
              padding:
                  const EdgeInsets.all(18),

              decoration: const BoxDecoration(
                shape: BoxShape.circle,

                gradient:
                    AppColors.primaryGradient,
              ),

              child: const Icon(
                Icons.add,
                color: Colors.white,
                size: 34,
              ),
            ),
          ),

          navItem(
            Icons.notifications,
            3,
          ),

          navItem(
            Icons.person,
            4,
          ),
        ],
      ),
    );
  }

  Widget navItem(
    IconData icon,
    int index,
  ) {
    final bool active =
        currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),

      child: Icon(
        icon,
        size: 30,

        color: active
            ? AppColors.primary
            : Colors.grey,
      ),
    );
  }
}