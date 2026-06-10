import 'package:flutter/material.dart';

class AppColors {
  // ── Brand core ────────────────────────────────────────────────────────────
  static const Color espresso   = Color(0xFF2A1F13); // primary text, logo
  static const Color bark       = Color(0xFF3D2B1A); // body text, dark surfaces
  static const Color amberClay  = Color(0xFFA0845C); // accent — CTAs, links, active

  // ── Surfaces ──────────────────────────────────────────────────────────────
  static const Color linen      = Color(0xFFEDE5D8); // card backgrounds, secondary
  static const Color parchment  = Color(0xFFF5EFE3); // hover, input backgrounds
  static const Color cream      = Color(0xFFFFFCF7); // page background (lightest)
  static const Color sand       = Color(0xFFD9D0C1); // borders, dividers
  static const Color muted      = Color(0xFF8C7E6A); // placeholders, secondary text

  // ── Semantic ──────────────────────────────────────────────────────────────
  static const Color successBg   = Color(0xFFDFF0E0);
  static const Color successText = Color(0xFF2B6336);
  static const Color warningBg   = Color(0xFFFDF0DC);
  static const Color warningText = Color(0xFF7A4F10);
  static const Color dangerBg    = Color(0xFFFAE3E3);
  static const Color dangerText  = Color(0xFF7A2828);

  // ── Role badges ───────────────────────────────────────────────────────────
  static const Color adminBadgeBg          = Color(0xFFEDE5D8);
  static const Color adminBadgeText        = Color(0xFF5C4530);
  static const Color providerBadgeBg       = Color(0xFFE8DFCF);
  static const Color providerBadgeText     = Color(0xFF4A3525);
  static const Color customerBadgeBg       = Color(0xFFF0EAE0);
  static const Color customerBadgeText     = Color(0xFF6B5440);

  // ── Convenience aliases ───────────────────────────────────────────────────
  static const Color primary    = bark;
  static const Color accent     = amberClay;
  static const Color background = cream;
  static const Color surface    = linen;
  static const Color border     = sand;
  static const Color error      = dangerText;
}
