import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Colors.black;
  static const Color background = Colors.grey;
  static const Color surface = Colors.white;
  static const Color onSurface = Colors.black87;
  static const Color secondary = Colors.grey;

  static final ColorScheme colorScheme = const ColorScheme.light(
    primary: primary,
    secondary: secondary,
    surface: surface,
    onSurface: onSurface,
    background: background,
  );
}