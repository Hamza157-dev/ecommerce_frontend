import 'package:flutter/material.dart';
import 'light_theme.dart';

class DarkTheme {
  // Kora is a light-mode design system — dark theme aliases to light.
  static ThemeData build() => LightTheme.build();
}
