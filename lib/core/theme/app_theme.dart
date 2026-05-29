import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme =
      ThemeData(
    brightness: Brightness.light,

    scaffoldBackgroundColor:
        AppColors.light,

    primaryColor: AppColors.primary,

    cardColor: Colors.white,

    textTheme:
        GoogleFonts.poppinsTextTheme(),

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,

      iconTheme: const IconThemeData(
        color: Colors.black,
      ),

      titleTextStyle:
          GoogleFonts.poppins(
        color: Colors.black,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  static ThemeData darkTheme =
      ThemeData(
    brightness: Brightness.dark,

    scaffoldBackgroundColor:
        AppColors.dark,

    primaryColor: AppColors.primary,

    cardColor: AppColors.cardDark,

    textTheme:
        GoogleFonts.poppinsTextTheme(
      ThemeData.dark().textTheme,
    ),

    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.dark,
      elevation: 0,

      titleTextStyle:
          GoogleFonts.poppins(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}