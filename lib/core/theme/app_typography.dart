import 'package:flutter/material.dart';

/// font-heading and font-body (design system 2.4). Bundle both in pubspec.yaml.
abstract final class AppFont {
  static const String heading = 'Manrope';
  static const String body = 'Poppins';
}

abstract final class AppTypography {
  static TextTheme textTheme({
    required Color primary,
    required Color secondary,
  }) {
    TextStyle h(double size, double line, FontWeight w) => TextStyle(
      fontFamily: AppFont.heading,
      fontSize: size,
      height: line / size,
      fontWeight: w,
      color: primary,
    );
    TextStyle b(double size, double line, FontWeight w, [Color? color]) =>
        TextStyle(
          fontFamily: AppFont.body,
          fontSize: size,
          height: line / size,
          fontWeight: w,
          color: color ?? primary,
        );

    // Perfect fifth (1.5) on a 16 base: 54, 36, 24, 16, 11.
    return TextTheme(
      displayLarge: h(54, 60, FontWeight.w800),
      displayMedium: h(36, 44, FontWeight.w800),
      displaySmall: h(36, 44, FontWeight.w800),
      headlineLarge: h(36, 44, FontWeight.w800),
      headlineMedium: h(24, 32, FontWeight.w800),
      headlineSmall: h(24, 32, FontWeight.w800),
      titleLarge: h(24, 32, FontWeight.w700),
      titleMedium: h(16, 24, FontWeight.w700),
      titleSmall: b(16, 24, FontWeight.w600),
      bodyLarge: b(16, 24, FontWeight.w400),
      bodyMedium: b(16, 24, FontWeight.w400),
      bodySmall: b(11, 16, FontWeight.w400, secondary),
      labelLarge: b(16, 24, FontWeight.w600),
      labelMedium: b(11, 16, FontWeight.w500),
      labelSmall: b(11, 16, FontWeight.w500, secondary),
    );
  }
}
