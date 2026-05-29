import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../screens/food/food_details_screen.dart';

class RestaurantCard extends StatelessWidget {
  final String image;
  final String title;
  final String rating;
  final String time;

  const RestaurantCard({
    super.key,
    required this.image,
    required this.title,
    required this.rating,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,

          MaterialPageRoute(
            builder: (_) => FoodDetailsScreen(
              image: image,
              title: title,
              rating: rating,
              price: "\$12.99",
            ),
          ),
        );
      },

      child: Container(
        margin: const EdgeInsets.only(
          bottom: 25,
        ),

        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,

          borderRadius:
              BorderRadius.circular(32),

          boxShadow: [
            BoxShadow(
              color:
                  Colors.black.withOpacity(
                0.08,
              ),

              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [
            Stack(
              children: [
                Hero(
                  tag: image,

                  child: ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),

                    child: Image.asset(
                      image,
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                Positioned(
                  top: 15,
                  right: 15,

                  child: Container(
                    padding:
                        const EdgeInsets.all(
                      10,
                    ),

                    decoration: BoxDecoration(
                      color:
                          Colors.white.withOpacity(
                        0.9,
                      ),

                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.favorite_border,
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding:
                  const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [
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
                            fontSize: 24,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ),

                      Container(
                        padding:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),

                        decoration:
                            BoxDecoration(
                          color: Colors.orange
                              .withOpacity(
                            0.15,
                          ),

                          borderRadius:
                              BorderRadius
                                  .circular(
                            20,
                          ),
                        ),

                        child: Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color:
                                  Colors.orange,
                              size: 18,
                            ),

                            const SizedBox(
                              width: 5,
                            ),

                            Text(
                              rating,
                              style:
                                  const TextStyle(
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        size: 20,
                        color: Colors.grey,
                      ),

                      const SizedBox(width: 6),

                      Text(
                        time,
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(width: 20),

                      const Icon(
                        Icons.delivery_dining,
                        size: 20,
                        color: Colors.grey,
                      ),

                      const SizedBox(width: 6),

                      const Text(
                        "Free Delivery",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      )
          .animate()
          .fade(duration: 600.ms)
          .moveY(begin: 40),
    );
  }
}