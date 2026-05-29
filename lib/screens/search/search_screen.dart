import 'package:flutter/material.dart';

class SearchScreen
    extends StatelessWidget {
  const SearchScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Search",
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText:
                    "Search foods...",

                prefixIcon: const Icon(
                  Icons.search,
                ),

                filled: true,

                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),

                  borderSide:
                      BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 30),

            Expanded(
              child: ListView.builder(
                itemCount: 10,

                itemBuilder:
                    (context, index) {
                  return ListTile(
                    leading:
                        const CircleAvatar(
                      child: Icon(
                        Icons.fastfood,
                      ),
                    ),

                    title: Text(
                      "Burger ${index + 1}",
                    ),

                    subtitle: const Text(
                      "Fast Food",
                    ),

                    trailing:
                        const Icon(
                      Icons.arrow_forward,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}