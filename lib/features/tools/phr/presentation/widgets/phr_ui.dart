import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Radius for buttons, inputs and chips (design system: 12).
/// Swap for AppRadius.control if you add one.
const double kPhrControlRadius = 12;

/// Radius for bottom sheets (design system: 24).
/// Swap for AppRadius.sheet if you add one.
const double kPhrSheetRadius = 24;

/// Primary button height (design system: 40 / 48 / 56).
const double kPhrButtonHeight = 56;

/// Compact button height used for the dashed upload / view-all buttons.
const double kPhrCompactButtonHeight = 48;

/// "28 Nov 2026"
String formatPhrDate(DateTime date) => DateFormat('d MMM yyyy').format(date);

/// "420 KB", "2.3 MB"
String formatPhrFileSize(int bytes) {
  if (bytes < 1024) return '$bytes B';
  final kb = bytes / 1024;
  if (kb < 1024) return '${kb.toStringAsFixed(0)} KB';
  return '${(kb / 1024).toStringAsFixed(1)} MB';
}

void showPhrSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
