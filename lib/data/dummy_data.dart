import '../models/category_model.dart';
import '../models/food_model.dart';

List<CategoryModel> categories = [
  CategoryModel(
    emoji: "🍔",
    title: "Burger",
  ),

  CategoryModel(
    emoji: "🍕",
    title: "Pizza",
  ),

  CategoryModel(
    emoji: "🥤",
    title: "Drinks",
  ),

  CategoryModel(
    emoji: "🍜",
    title: "Noodles",
  ),
];

List<FoodModel> foods = [
  FoodModel(
    image: "assets/burger.jpg",
    title: "Burger House",
    subtitle: "American Burger",
    price: "\$12.99",
    rating: "4.8",
    time: "20-25 min",
  ),

  FoodModel(
    image: "assets/pizza.jpg",
    title: "Italian Pizza",
    subtitle: "Cheesy Pizza",
    price: "\$16.99",
    rating: "4.9",
    time: "25-30 min",
  ),
];