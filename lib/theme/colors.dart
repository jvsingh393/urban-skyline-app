import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand Colors
  static const Color navy = Color(0xFF1E3A8A);
  static const Color navyDark = Color(0xFF152E6E);
  static const Color navyLight = Color(0xFF2D4FAA);
  static const Color gold = Color(0xFFB8860B);
  static const Color goldLight = Color(0xFFD4A017);
  static const Color goldXLight = Color(0xFFF5E6C0);

  // Neutrals
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF8F9FC);
  static const Color lightGray = Color(0xFFF3F4F6);
  static const Color borderGray = Color(0xFFE5E7EB);
  static const Color textLight = Color(0xFF9CA3AF);
  static const Color textMid = Color(0xFF6B7280);
  static const Color textDark = Color(0xFF374151);
  static const Color textBlack = Color(0xFF111827);

  // Accents
  static const Color whatsAppGreen = Color(0xFF25D366);
  static const Color red = Color(0xFFEF4444);
  static const Color success = Color(0xFF10B981);

  // Gradients
  static const LinearGradient navyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [navy, navyDark],
  );

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xCC1E3A8A), Color(0xEE0D1F4E)],
  );

  static const LinearGradient cardOverlayGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0xDD111827)],
  );
}
