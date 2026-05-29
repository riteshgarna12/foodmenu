import 'package:flutter/material.dart';

class Responsive {
  static double width(
    BuildContext context,
  ) {
    return MediaQuery.of(context)
        .size
        .width;
  }

  static double height(
    BuildContext context,
  ) {
    return MediaQuery.of(context)
        .size
        .height;
  }

  static bool isMobile(
    BuildContext context,
  ) {
    return width(context) < 650;
  }

  static bool isTablet(
    BuildContext context,
  ) {
    return width(context) >= 650;
  }

  static double dynamicWidth(
    BuildContext context,
    double value,
  ) {
    return width(context) * value;
  }

  static double dynamicHeight(
    BuildContext context,
    double value,
  ) {
    return height(context) * value;
  }
}