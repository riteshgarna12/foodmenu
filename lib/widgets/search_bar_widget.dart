import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 20,
      ),

      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,

        borderRadius:
            BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              0.05,
            ),

            blurRadius: 15,
          ),
        ],
      ),

      child: TextField(
        decoration: InputDecoration(
          border: InputBorder.none,

          icon: const Icon(
            Icons.search,
          ),

          hintText:
              "Search food, restaurants...",
        ),
      ),
    );
  }
}