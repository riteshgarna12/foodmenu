import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../widgets/ingredient_chip.dart';
import '../../widgets/quantity_selector.dart';

class FoodDetailsScreen extends StatelessWidget {
  final String image;
  final String title;
  final String rating;
  final String price;

  const FoodDetailsScreen({
    super.key,
    required this.image,
    required this.title,
    required this.rating,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// IMAGE
          Hero(
            tag: image,

            child: SizedBox(
              height: 400,
              width: double.infinity,

              child: Image.asset(
                image,
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// TOP BUTTONS
          SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets.all(20),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                children: [
                  circleButton(
                    context,
                    Icons.arrow_back,
                    () {
                      Navigator.pop(
                        context,
                      );
                    },
                  ),

                  circleButton(
                    context,
                    Icons.favorite_border,
                    () {},
                  ),
                ],
              ),
            ),
          ),

          /// CONTENT
          Align(
            alignment: Alignment.bottomCenter,

            child: Container(
              height:
                  MediaQuery.of(context)
                          .size
                          .height *
                      0.55,

              padding:
                  const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color:
                    Theme.of(context)
                        .scaffoldBackgroundColor,

                borderRadius:
                    const BorderRadius.vertical(
                  top:
                      Radius.circular(40),
                ),
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [
                  /// TITLE
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .spaceBetween,

                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style:
                              const TextStyle(
                            fontSize: 30,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ),

                      const QuantitySelector(),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// RATING
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color:
                            Colors.orange,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        rating,
                        style:
                            const TextStyle(
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),

                      const SizedBox(width: 20),

                      const Icon(
                        Icons.access_time,
                      ),

                      const SizedBox(width: 5),

                      const Text(
                        "20 - 25 min",
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  /// DESCRIPTION
                  const Text(
                    "Description",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    "Juicy grilled burger with fresh vegetables, cheese, and delicious sauce served with crispy fries.",
                    style: TextStyle(
                      color: Colors.grey,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 25),

                  /// INGREDIENTS
                  const Text(
                    "Ingredients",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  SingleChildScrollView(
                    scrollDirection:
                        Axis.horizontal,

                    child: Row(
                      children: const [
                        IngredientChip(
                          text: "Cheese",
                        ),

                        IngredientChip(
                          text: "Tomato",
                        ),

                        IngredientChip(
                          text: "Onion",
                        ),

                        IngredientChip(
                          text: "Meat",
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  /// PRICE + BUTTON
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .spaceBetween,

                    children: [
                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [
                          const Text(
                            "Price",
                            style: TextStyle(
                              color:
                                  Colors.grey,
                            ),
                          ),

                          const SizedBox(
                            height: 5,
                          ),

                          Text(
                            price,
                            style:
                                const TextStyle(
                              fontSize: 32,
                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(
                        height: 60,
                        width: 190,

                        child: ElevatedButton(
                          style:
                              ElevatedButton
                                  .styleFrom(
                            backgroundColor:
                                AppColors
                                    .primary,

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                22,
                              ),
                            ),
                          ),

                          onPressed: () {},

                          child: const Text(
                            "Add To Cart",
                            style:
                                TextStyle(
                              fontSize: 18,
                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget circleButton(
    BuildContext context,
    IconData icon,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding:
            const EdgeInsets.all(14),

        decoration: BoxDecoration(
          color:
              Colors.white.withOpacity(0.9),

          shape: BoxShape.circle,
        ),

        child: Icon(icon),
      ),
    );
  }
}