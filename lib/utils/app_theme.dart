import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colores Netflix
  static const Color netflixRed = Color(0xFFE50914);
  static const Color netflixBlack = Color(0xFF000000);
  static const Color netflixDarkGray = Color(0xFF141414);
  static const Color netflixLightGray = Color(0xFF757575);
  static const Color netflixWhite = Color(0xFFFFFFFF);

  // Tema principal de la aplicación
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: netflixRed,
      scaffoldBackgroundColor: netflixBlack,
      colorScheme: const ColorScheme.dark(
        primary: netflixRed,
        surface: netflixDarkGray,
        onSurface: netflixWhite,
        secondary: netflixLightGray,
      ),
      
      // Tipografía 1: Títulos principales
      textTheme: TextTheme(
        displayLarge: GoogleFonts.inter(
          fontSize: 48,
          fontWeight: FontWeight.bold,
          color: netflixWhite,
        ),
        displayMedium: GoogleFonts.inter(
          fontSize: 40,
          fontWeight: FontWeight.bold,
          color: netflixWhite,
        ),
        
        // Tipografía 2: Títulos de sección
        headlineLarge: GoogleFonts.roboto(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          color: netflixWhite,
        ),
        headlineMedium: GoogleFonts.roboto(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: netflixWhite,
        ),
        
        // Tipografía 3: Texto del cuerpo
        bodyLarge: GoogleFonts.openSans(
          fontSize: 18,
          fontWeight: FontWeight.normal,
          color: netflixWhite,
        ),
        bodyMedium: GoogleFonts.openSans(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: netflixWhite,
        ),
        bodySmall: GoogleFonts.openSans(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: netflixLightGray,
        ),
      ),

      // Botones
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: netflixRed,
          foregroundColor: netflixWhite,
          textStyle: GoogleFonts.roboto(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        ),
      ),

      // Campo de texto
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey[800],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: BorderSide.none,
        ),
        hintStyle: GoogleFonts.openSans(
          color: netflixLightGray,
          fontSize: 16,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),

      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: netflixRed,
        ),
      ),

      // Cards
      cardTheme: CardThemeData(
        color: netflixDarkGray,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}