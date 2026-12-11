import 'package:flutter/material.dart';

class AppStyle {
  // Backgrounds
  static const bg = Color(0xFFF6F4F2); // warm off-white (light screens)
  static const darkBg = Color(0xFF0B0B0C); // detail screen

  // Brand
  static const accent = Color(0xFFFF5A36); // coral orange
  static const accentSoft = Color(0xFFFFE6DE); // selected chip bg
  static const green = Color(0xFF22B573);
  static const red = Color(0xFFE5484D);

  /// Legacy alias so old code that used `AppStyle.lime` keeps compiling.
  static const lime = accent;

  // Surfaces
  static const card = Colors.white;
  static const cardDark = Color(0xFF1A1A1C);
  static const chip = Color(0xFFF1ECE8);
  static const stroke = Color(0xFFEAE5E1);
  static const strokeDark = Color(0xFF2B2B2E);

  // Text
  static const ink = Color(0xFF121212);
  static const muted = Color(0xFF8C8782);
  static const mutedDark = Color(0xFF8A8A90);

  // Gradients
  static const blackGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2A2A2D), Color(0xFF0C0C0D)],
  );

  static const accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF7A4D), Color(0xFFFF4A2A)],
  );

  static const glowBg = BoxDecoration(color: bg);
  static const plainBg = BoxDecoration(color: bg);
  static const darkDecoration = BoxDecoration(
    gradient: RadialGradient(
      center: Alignment(0.9, -1.1),
      radius: 1.2,
      colors: [Color(0xFF2A1510), darkBg],
      stops: [0.0, 0.6],
    ),
  );

  static final softShadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.05),
      blurRadius: 18,
      offset: const Offset(0, 6),
    ),
  ];

  static TextStyle text(double size,
          {FontWeight w = FontWeight.w500, Color color = ink}) =>
      TextStyle(
        fontSize: size,
        fontWeight: w,
        color: color,
        decoration: TextDecoration.none,
      );

  static Color change(double pct) => pct >= 0 ? green : red;
}