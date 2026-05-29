import 'package:flutter/material.dart';

class FoodGrid extends StatelessWidget {
  const FoodGrid({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,

      physics:
          const NeverScrollableScrollPhysics(),

      itemCount: 4,

      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 18,
        mainAxisSpacing: 18,
        childAspectRatio: 0.72,
      ),

      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color:
                Theme.of(context)
                    .cardColor,

            borderRadius:
                BorderRadius.circular(28),
          ),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),

                  child: Image.asset(
                    "assets/burger.jpg",
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              Padding(
                padding:
                    const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [
                    const Text(
                      "Cheese Burger",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "\$12.99",
                      style: TextStyle(
                        color: Colors.orange,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,

                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.star,
                              color:
                                  Colors.orange,
                              size: 18,
                            ),

                            SizedBox(width: 5),

                            Text("4.9"),
                          ],
                        ),

                        Container(
                          padding:
                              const EdgeInsets
                                  .all(8),

                          decoration:
                              const BoxDecoration(
                            color: Color(
                              0xff6C63FF,
                            ),

                            shape:
                                BoxShape.circle,
                          ),

                          child: const Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}