import 'package:flutter/material.dart';

class AppTheme {
  // ── Backgrounds ──────────────────────────────────────────────
  static const Color bgDeep   = Color(0xFF080B14);
  static const Color bgMid    = Color(0xFF0A1628);
  static const Color bgCard   = Color(0xFF0D1B2A);

  // ── Accents ───────────────────────────────────────────────────
  static const Color teal     = Color(0xFF00E4BE);
  static const Color tealDim  = Color(0xFF00B899);
  static const Color amber    = Color(0xFFFFB43C);
  static const Color amberDim = Color(0xFFCC8C28);

  // ── Text ──────────────────────────────────────────────────────
  static const Color textPrimary   = Color(0xFFE8F4F0);
  static const Color textSecondary = Color(0xFF7EA8BC);
  static const Color textMuted     = Color(0xFF3D6070);

  // ── Glass surface ────────────────────────────────────────────
  static const Color glassBorder = Color(0x14FFFFFF);
  static const Color glassFill   = Color(0x08FFFFFF);

  // ── Glass card decoration ─────────────────────────────────────
  static BoxDecoration glassCard({double radius = 18}) => BoxDecoration(
    color: glassFill,
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: glassBorder, width: 0.8),
  );

  // ── Display font (Space Grotesk) ─────────────────────────────
  static TextStyle displayFont({
    double size = 16,
    FontWeight weight = FontWeight.w500,
    Color color = textPrimary,
    double? letterSpacing,
    double? height,
  }) =>
      TextStyle(
        fontFamily: 'SpaceGrotesk',
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: letterSpacing,
        height: height,
      );

  // ── Body font (DM Sans) ───────────────────────────────────────
  static TextStyle bodyFont({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color color = textSecondary,
    double? letterSpacing,
    double? height,
  }) =>
      TextStyle(
        fontFamily: 'DMSans',
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: letterSpacing,
        height: height,
      );
}