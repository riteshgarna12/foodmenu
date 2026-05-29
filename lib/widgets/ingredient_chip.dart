import 'package:flutter/material.dart';

class IngredientChip extends StatelessWidget {
  final String text;

  const IngredientChip({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.only(right: 10),

      padding:
          const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 10,
      ),

      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,

        borderRadius:
            BorderRadius.circular(18),
      ),

      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}