import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

class CustomButton
    extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 65,
      width: double.infinity,

      child: ElevatedButton(
        style:
            ElevatedButton.styleFrom(
          backgroundColor:
              AppColors.primary,

          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              24,
            ),
          ),
        ),

        onPressed: onTap,

        child: Text(
          text,
          style: const TextStyle(
            fontSize: 20,
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ),
    );
  }
}