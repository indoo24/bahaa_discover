import 'package:flutter/material.dart';

/// App color palette inspired by Al Baha's natural green landscapes
class AppColors {
  // Primary Colors - Green theme
  static const Color primary = Color(0xFF2E7D32); // Forest Green
  static const Color primaryLight = Color(0xFF60AD5E);
  static const Color primaryDark = Color(0xFF005005);
  
  // Secondary Colors
  static const Color secondary = Color(0xFF8BC34A); // Light Green
  static const Color secondaryLight = Color(0xFFBEF67A);
  static const Color secondaryDark = Color(0xFF5A9216);
  
  // Accent Colors
  static const Color accent = Color(0xFFFF9800); // Orange for highlights
  static const Color accentLight = Color(0xFFFFC947);
  static const Color accentDark = Color(0xFFC66900);
  
  // Background Colors
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF0F4F0);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFFBDBDBD);
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);
  
  // Rating Colors
  static const Color ratingGold = Color(0xFFFFD700);
  
  // Category Colors
  static const Color categoryForest = Color(0xFF1B5E20);
  static const Color categoryHeritage = Color(0xFF6D4C41);
  static const Color categoryPark = Color(0xFF43A047);
  static const Color categoryRestaurant = Color(0xFFE64A19);
  static const Color categoryHotel = Color(0xFF1976D2);
  static const Color categoryActivity = Color(0xFF7B1FA2);
  
  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    colors: [accent, accentLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
