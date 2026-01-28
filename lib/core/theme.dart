import 'package:flutter/material.dart';

final ThemeData noteHiveTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,

  // Main color scheme – vibrant teal/green (feels fresh & modern)
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF00D084), // Electric mint/teal
    brightness: Brightness.dark,
    primary: const Color(0xFF00D084),
    secondary: const Color(0xFF7C3AED), // Purple accent for variety
    surface: const Color(0xFF0D1B2A), // Deep navy background
    surfaceContainerLowest: const Color(0xFF0A1526),
    surfaceContainerLow: const Color(0xFF0F1F36),
    surfaceContainer: const Color(0xFF112240),
    surfaceContainerHigh: const Color(0xFF15294D),
    surfaceContainerHighest: const Color(0xFF1A3266),
    onSurface: Colors.white,
    onSurfaceVariant: Colors.white70,
  ),

  // Background – deep subtle gradient feel
  scaffoldBackgroundColor: const Color(0xFF0A1428),

  // Cards – glassmorphism style
  cardTheme: CardThemeData(
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    color: Colors.white.withOpacity(0.06),
    clipBehavior: Clip.antiAlias,
    margin: EdgeInsets.zero,
  ),

  // AppBar – transparent with blur (feels floating)
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: true,
    foregroundColor: Colors.white,
    titleTextStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.3,
    ),
  ),

  // Text selection
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: const Color(0xFF00D084),
    selectionColor: const Color(0xFF00D084).withOpacity(0.4),
    selectionHandleColor: const Color(0xFF00D084),
  ),

  // Input decoration
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white.withOpacity(0.05),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFF00D084), width: 1.5),
    ),
    hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
  ),

  // Chips (categories)
  chipTheme: ChipThemeData(
    backgroundColor: Colors.white.withOpacity(0.08),
    selectedColor: const Color(0xFF00D084),
    labelStyle: const TextStyle(fontWeight: FontWeight.w500),
    checkmarkColor: Colors.black,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
  ),

  // Floating Action Button
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: Color(0xFF00D084),
    foregroundColor: Colors.black,
    elevation: 8,
    shape: CircleBorder(),
  ),

  // Divider
  dividerColor: Colors.white.withOpacity(0.1),

  // Dialogs
  dialogBackgroundColor: const Color(0xFF112240),
  dialogTheme: DialogThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
  ),

  // Font family (optional – add Google Fonts if you want)
  fontFamily: 'SF Pro Display', // iOS feel, or use GoogleFonts
  textTheme: const TextTheme(
    headlineMedium: TextStyle(fontWeight: FontWeight.w700),
    titleLarge: TextStyle(fontWeight: FontWeight.w600),
    bodyLarge: TextStyle(fontSize: 16, height: 1.5),
  ),
);

// Optional: Add this extension for quick access
extension ThemeX on BuildContext {
  Color get primaryColor => Theme.of(this).colorScheme.primary;
  Color get surfaceColor => Theme.of(this).colorScheme.surface;
}
