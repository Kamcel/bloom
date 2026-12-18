import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/tools/safety_circle/presentation/utils/care_circle_l10n.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

const double kScControlRadius = 12;
const double kScSheetRadius = 24;
const double kScButtonHeight = 56;

EdgeInsets get scScreenInsets =>
    EdgeInsets.symmetric(horizontal: AppInsets.screenHorizontal);

void showScSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

Future<void> callNumber(BuildContext context, String phone) async {
  final cleaned = phone.replaceAll(RegExp(r'[^\d+]'), '');
  var opened = false;

  try {
    opened = await launchUrl(Uri(scheme: 'tel', path: cleaned));
  } catch (_) {
    opened = false;
  }

  if (!opened && context.mounted) {
    showScSnack(context, context.careL10n.careCircleCallError(phone));
  }
}

String? validateScPhone(
  BuildContext context,
  String? value, {
  required bool required,
}) {
  final text = value?.trim() ?? '';
  final l10n = context.careL10n;

  if (text.isEmpty) {
    return required ? l10n.careCirclePhoneRequiredError : null;
  }
  if (!RegExp(r'^\+?[0-9\s\-()]+$').hasMatch(text)) {
    return l10n.careCirclePhoneCharactersError;
  }

  final digits = text.replaceAll(RegExp(r'\D'), '');
  if (digits.length < 7 || digits.length > 15) {
    return l10n.careCirclePhoneInvalidError;
  }
  return null;
}

String? nullIfBlank(String? value) {
  final text = value?.trim();
  return (text == null || text.isEmpty) ? null : text;
}
