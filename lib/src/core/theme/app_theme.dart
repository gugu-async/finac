import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:finac/src/core/theme/app_colors.dart';

class AppTheme {
  //LIGHT
  static ThemeData light = ThemeData(
    textTheme: GoogleFonts.poppinsTextTheme().apply(
      bodyColor: AppColors.lightText,
      displayColor: AppColors.lightText,
    ),
    primaryColor: AppColors.lightPrimaryColor,
    scaffoldBackgroundColor: AppColors.lightScaffoldColor,
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.lightNavigationColor,
    ),
    iconTheme: IconThemeData(color: AppColors.lightIconThemeColor),
    shadowColor: AppColors.lightShadowColor,
    cardColor: AppColors.lightCardColor,

    disabledColor: AppColors.grey3,
    inputDecorationTheme: InputDecorationTheme(
      enabledBorder: OutlineInputBorder(
        borderRadius: .circular(9.0),
        borderSide: BorderSide(color: Colors.transparent),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: .circular(9.0),
        borderSide: BorderSide(color: AppColors.lightPrimaryColor),
      ),
      fillColor: AppColors.lightFillColor,
      filled: true,
      contentPadding: .all(5),
      hintStyle: const TextStyle(fontSize: 15),
    ),
    hintColor: AppColors.lightHintColor,
    canvasColor: AppColors.lightCanvasColor,
    highlightColor: AppColors.lightHighlightColor,
  );

  //DARK
  static ThemeData dark = ThemeData(
    textTheme: GoogleFonts.poppinsTextTheme().apply(
      bodyColor: AppColors.darkText,
      displayColor: AppColors.darkText,
    ),
    primaryColor: AppColors.darkPrimaryColor,
    scaffoldBackgroundColor: AppColors.darkScaffoldColor,
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.darkNavigationColor,
    ),
    iconTheme: IconThemeData(color: AppColors.darkIconThemeColor),
    shadowColor: AppColors.darkShadowColor,
    cardColor: AppColors.darkCardColor,

    disabledColor: AppColors.grey3,
    inputDecorationTheme: InputDecorationTheme(
      enabledBorder: OutlineInputBorder(
        borderRadius: .circular(9.0),
        borderSide: const BorderSide(color: Colors.transparent),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: .circular(9.0),
        borderSide: BorderSide(color: AppColors.darkPrimaryColor),
      ),
      fillColor: AppColors.darkFillColor,
      filled: true,
      contentPadding: .all(5),
      hintStyle: TextStyle(fontSize: 15, color: AppColors.darkText),
    ),
    hintColor: AppColors.darkHintColor,
    canvasColor: AppColors.darkCanvasColor,
    highlightColor: AppColors.darkHighlightColor,
  );

  static BoxShadow shadowBox(Color color) => BoxShadow(
    color: color,
    spreadRadius: 1,
    blurRadius: 4,
    offset: const Offset(0, 1),
  );
}
