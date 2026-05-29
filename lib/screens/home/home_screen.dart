import 'package:flutter/material.dart';

import '../../widgets/animated_search_bar.dart';
import '../../widgets/category_card.dart';
import '../../widgets/food_grid.dart';
import '../../widgets/offer_card.dart';
import '../../widgets/restaurant_card.dart';
import '../../widgets/section_title.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onThemeChanged;

  const HomeScreen({
    super.key,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),

        slivers: [
          /// APP BAR
          SliverAppBar(
            floating: true,
            pinned: false,
            backgroundColor: Colors.transparent,
            elevation: 0,

            titleSpacing: 20,

            title: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: const [
                Text(
                  "Deliver To",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  "New York, USA",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            actions: [
              IconButton(
                onPressed: onThemeChanged,
                icon: const Icon(
                  Icons.dark_mode,
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(
                  right: 20,
                ),

                child: CircleAvatar(
                  radius: 22,
                  backgroundImage:
                      AssetImage(
                    'assets/profile.jpg',
                  ),
                ),
              ),
            ],
          ),

          /// BODY
          SliverPadding(
            padding:
                const EdgeInsets.all(20),

            sliver: SliverList(
              delegate:
                  SliverChildListDelegate(
                [
                  /// SEARCH
                  const AnimatedSearchBar(),

                  const SizedBox(height: 30),

                  /// OFFER
                  const OfferCard(),

                  const SizedBox(height: 35),

                  /// CATEGORIES
                  SectionTitle(
                    title: "Categories",
                    onTap: () {},
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    height: 130,

                    child: ListView(
                      scrollDirection:
                          Axis.horizontal,

                      physics:
                          const BouncingScrollPhysics(),

                      children: const [
                        CategoryCard(
                          title: "Burger",
                          emoji: "🍔",
                        ),

                        CategoryCard(
                          title: "Pizza",
                          emoji: "🍕",
                        ),

                        CategoryCard(
                          title: "Drinks",
                          emoji: "🥤",
                        ),

                        CategoryCard(
                          title: "Dessert",
                          emoji: "🍰",
                        ),

                        CategoryCard(
                          title: "Coffee",
                          emoji: "☕",
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 35),

                  /// TRENDING
                  SectionTitle(
                    title: "Trending Now",
                    onTap: () {},
                  ),

                  const SizedBox(height: 20),

                  const RestaurantCard(
                    image:
                        "assets/burger.jpeg",
                    title:
                        "Burger House",
                    rating: "4.8",
                    time: "20 min",
                  ),

                  const RestaurantCard(
                    image:
                        "assets/pizza.jpeg",
                    title:
                        "Italian Pizza",
                    rating: "4.9",
                    time: "25 min",
                  ),

                  const SizedBox(height: 35),

                  /// POPULAR FOODS
                  SectionTitle(
                    title: "Popular Foods",
                    onTap: () {},
                  ),

                  const SizedBox(height: 20),

                  const FoodGrid(),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}