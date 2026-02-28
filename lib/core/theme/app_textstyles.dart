import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyle{
   // En tête
   static TextStyle h1 = GoogleFonts.poppins(
    fontSize: 32,
    fontWeight: FontWeight.w900,
    height: 1.2,
    letterSpacing: -0.5,
   );
   static TextStyle h2 = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.5,
   );
   static TextStyle h3 = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
   );
   
   // Corps de Texte
   static TextStyle bodyLarge = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w400,
   );
   static TextStyle bodyMedium = GoogleFonts.poppins(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.2,
   );
   static TextStyle bodySmall = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w400,
   );

   // Corps de Texte Italique
   static TextStyle bodyLargeItalic = GoogleFonts.poppins(
    fontSize: 16,
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w400,
   );
   static TextStyle bodyMediumItalic = GoogleFonts.poppins(
    fontSize: 15,
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.2,
   );
   static TextStyle bodySmallItalic = GoogleFonts.poppins(
    fontSize: 14,
    fontStyle: FontStyle.italic,
    fontWeight: FontWeight.w400,
   );
   
   // Texte des boutons
   static TextStyle buttonLarge = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.w900,
    letterSpacing: 0.5,
   );
   static TextStyle buttonMedium = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w900,
   );
   static TextStyle buttonSmall = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w900,
   );

   // Texte des widgets Label
   static TextStyle labelMedium = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w500,
   );
   static TextStyle labelSmall = GoogleFonts.poppins(
    fontSize: 12,
    fontWeight: FontWeight.w400,
   );

   // fonctions d'assistance pour les variations de couleur
   static TextStyle withColor(TextStyle style, Color color){
    return style.copyWith(color:color);
   } 

   // fonctions d'assistance pour les variations de taile
   static TextStyle withWeight(TextStyle style, FontWeight weight) {
    return style.copyWith(fontWeight: weight);
   }
}
