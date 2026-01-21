import 'package:flutter/material.dart';

/// Constantes de couleurs pour l'application
class AppColors {
  AppColors._(); // Constructeur privé pour empêcher l'instanciation

  // Couleurs principales
  static const Color primaryBrown = Color(0xFF8B4513);
  static const Color secondaryBrown = Color(0xFFCD853F);
  static const Color chocolate = Color(0xFFD2691E);
  static const Color goldenBrown = Color(0xFFB8860B);
  static const Color beige = Color(0xFFDEB887);
  static const Color lightBeige = Color(0xFFFFE4B5);
  static const Color sienna = Color(0xFFA0522D);

  // Dégradé de fond
  static const List<Color> backgroundGradient = [
        primaryBrown,
        secondaryBrown,
        chocolate,
        goldenBrown,
      ];

  // Couleurs avec opacité
  static Color whiteWithOpacity(double opacity) =>
      Colors.white.withValues(alpha: opacity);

  static Color blackWithOpacity(double opacity) =>
      Colors.black.withValues(alpha: opacity);
}

