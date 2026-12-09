import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Radius for buttons, inputs and chips (design system: 12).
const double kScControlRadius = 12;

/// Radius for bottom sheets (design system: 24).
const double kScSheetRadius = 24;

/// Primary button height (design system: 40 / 48 / 56).
const double kScButtonHeight = 56;

/// Horizontal screen padding as EdgeInsets.
/// Same idea as `phrScreenInsets`. If you moved that into core, reuse it here.
EdgeInsets get scScreenInsets =>
    EdgeInsets.symmetric(horizontal: AppInsets.screenHorizontal);

void showScSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Opens the phone's dialer with [phone] filled in.
///
/// Only ever called from a button the mother taps. The dialer still needs her
/// to press call, so nothing is dialled automatically.
Future<void> callNumber(BuildContext context, String phone) async {
  final cleaned = phone.replaceAll(RegExp(r'[^\d+]'), '');
  var opened = false;

  try {
    opened = await launchUrl(Uri(scheme: 'tel', path: cleaned));
  } catch (_) {
    opened = false;
  }

  if (!opened && context.mounted) {
    showScSnack(context, 'Couldn’t open the phone app. The number is $phone.');
  }
}

/// Null when valid. A blank value is valid unless [required].
String? validateScPhone(String? value, {required bool required}) {
  final text = value?.trim() ?? '';

  if (text.isEmpty) {
    return required ? 'Add a phone number so you can call them' : null;
  }
  if (!RegExp(r'^\+?[0-9\s\-()]+$').hasMatch(text)) {
    return 'Use digits, spaces, + or - only';
  }

  final digits = text.replaceAll(RegExp(r'\D'), '');
  if (digits.length < 7 || digits.length > 15) {
    return 'That number doesn’t look right';
  }
  return null;
}

/// Trims [value]; returns null if nothing is left.
String? nullIfBlank(String? value) {
  final text = value?.trim();
  return (text == null || text.isEmpty) ? null : text;
}
