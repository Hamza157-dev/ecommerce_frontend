import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static TextTheme get textTheme => GoogleFonts.plusJakartaSansTextTheme(
    const TextTheme(
      // display — 32px w500
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w500,
        letterSpacing: -1.0,
        height: 1.15,
        color: AppColors.espresso,
      ),
      // h1 — 22px w500
      displayMedium: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.22,
        height: 1.3,
        color: AppColors.espresso,
      ),
      // h2 — 17px w500
      displaySmall: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        letterSpacing: 0,
        height: 1.4,
        color: AppColors.espresso,
      ),
      // body — 15px w400
      bodyLarge: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
        height: 1.65,
        color: AppColors.bark,
      ),
      // small — 13px w400
      bodyMedium: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
        height: 1.5,
        color: AppColors.bark,
      ),
      // label — 12px w500 uppercase
      labelLarge: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.72,
        height: 1,
        color: AppColors.espresso,
      ),
      // caption — 11px w400
      bodySmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
        height: 1.4,
        color: AppColors.muted,
      ),
      // muted medium — used for secondary/hint text
      labelMedium: TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
        color: AppColors.muted,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
        color: AppColors.muted,
      ),
    ),
  );
}
