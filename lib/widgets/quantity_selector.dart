import 'package:flutter/material.dart';

class QuantitySelector extends StatefulWidget {
  const QuantitySelector({super.key});

  @override
  State<QuantitySelector> createState() =>
      _QuantitySelectorState();
}

class _QuantitySelectorState
    extends State<QuantitySelector> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 12,
      ),

      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,

        borderRadius:
            BorderRadius.circular(20),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          GestureDetector(
            onTap: () {
              if (quantity > 1) {
                setState(() {
                  quantity--;
                });
              }
            },

            child: const Icon(
              Icons.remove,
            ),
          ),

          Padding(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 20,
            ),

            child: Text(
              quantity.toString(),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          GestureDetector(
            onTap: () {
              setState(() {
                quantity++;
              });
            },

            child: const Icon(
              Icons.add,
            ),
          ),
        ],
      ),
    );
  }
}