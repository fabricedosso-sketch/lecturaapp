import 'package:flutter/material.dart';

class AppThemes{
  // Les Couleurs de l'app
  static const Color primaryColor =  Color.fromRGBO(249, 165, 48, 0.94); // Couleur principale 
  static const Color secondaryColor = Color.fromRGBO(249, 165, 48, 0.5); // Couleur secondaire
  static const Color tertiaryColor = Color.fromRGBO(249, 165, 48, 0.2); // Couleur secondaire
  static const Color backgroundColor = Colors.white;
  static const Color cardColor = Color.fromRGBO(204, 204, 204, 0.2);
  static const Color warningColor = Color.fromRGBO(255, 31, 35, 1);
  static const Color secondaryWarningColor = Color.fromRGBO(255, 31, 35, 0.2);
  static const Color successColor = Color(0xFF388E3C);

  // Thème de l'app
  static final theme = ThemeData(
    primaryColor:  primaryColor,
    scaffoldBackgroundColor: backgroundColor,
    brightness: Brightness.light,
    appBarTheme: const AppBarTheme(
      backgroundColor: backgroundColor,
      elevation: 0,
      iconTheme: IconThemeData(
        color: Colors.black,
      ),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      primary: primaryColor,
      secondary: secondaryColor,
      tertiary: tertiaryColor,
      error: warningColor,
      onError: secondaryWarningColor,
      brightness: Brightness.light,
      surface: backgroundColor
    ),
    cardColor: Colors.white,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor:  Color(0xFFff5722),
      unselectedItemColor: Colors.grey,
    )
  );

}