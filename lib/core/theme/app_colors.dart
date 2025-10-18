import 'package:flutter/material.dart';

class AppColors {
  // Primary colors inspired by mosque architecture
  static const Color primary = Color(0xFF2C5F41); // Deep mosque green
  static const Color primaryLight = Color(0xFF4A8B6B); // Light mosque green
  static const Color primaryDark = Color(0xFF1A3A28); // Very dark green
  
  // Secondary colors from mosque imagery
  static const Color secondary = Color(0xFFD4AF37); // Golden dome color
  static const Color accent = Color(0xFFB8860B); // Dark gold accent
  static const Color tertiary = Color(0xFF8B4513); // Warm brown from stone
  
  // Background colors inspired by mosque atmosphere
  static const Color background = Color(0xFFF5F2E8); // Warm cream background
  static const Color surface = Color(0xFFFFFDF7); // Off-white surface
  static const Color surfaceVariant = Color(0xFFEDE8D3); // Light warm beige
  
  // Text colors
  static const Color onPrimary = Colors.white;
  static const Color onSecondary = Color(0xFF1A1A1A);
  static const Color onBackground = Color(0xFF2C2C2C);
  static const Color onSurface = Color(0xFF2C2C2C);
  static const Color textSecondary = Color(0xFF6B6B6B);
  static const Color textLight = Color(0xFF8A8A8A);
  
  // Status colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53E3E);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);
  
  // Gradient colors inspired by mosque lighting
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF4A8B6B), // Light mosque green
      Color(0xFF2C5F41), // Deep mosque green
      Color(0xFF1A3A28), // Very dark green
    ],
  );
  
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFFFFDF7), // Light cream
      Color(0xFFF5F2E8), // Warm cream
      Color(0xFFEDE8D3), // Deeper warm beige
    ],
  );
  
  static const LinearGradient goldenGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFD700), // Bright gold
      Color(0xFFD4AF37), // Golden dome
      Color(0xFFB8860B), // Dark gold
    ],
  );
  
  // Mosque-inspired shadow colors
  static const Color shadowLight = Color(0x1A2C5F41);
  static const Color shadowMedium = Color(0x332C5F41);
  static const Color shadowDark = Color(0x4D1A3A28);
}
