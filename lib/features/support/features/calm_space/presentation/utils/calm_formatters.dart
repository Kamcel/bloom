import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

String stepCountLabel(BuildContext context, int count) {
  final l10n = AppLocalizations.of(context)!;

  return count == 1 ? l10n.calmStepCountOne : l10n.calmStepCountOther(count);
}

String practiceMeta(BuildContext context, CalmPractice practice) {
  final l10n = AppLocalizations.of(context)!;

  return '${l10n.calmSessionLengthMinutes(practice.estimatedDurationMinutes)}'
      ' · ${stepCountLabel(context, practice.steps.length)}';
}

String formatSessionLength(BuildContext context, Duration duration) {
  final l10n = AppLocalizations.of(context)!;

  return duration.inSeconds < 60
      ? l10n.calmSessionLengthUnderMinute
      : l10n.calmSessionLengthMinutes(duration.inMinutes);
}

String formatSessionDate(BuildContext context, DateTime date) {
  final locale = Localizations.localeOf(context).toString();

  return DateFormat('EEE, MMM d · h:mm a', locale).format(date);
}
