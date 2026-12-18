import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

/// 0:52 style clock, or 1:05:09 once past an hour. Never negative.
String formatClock(Duration duration) {
  final total = duration.inSeconds < 0 ? 0 : duration.inSeconds;
  final hours = total ~/ 3600;
  final minutes = (total % 3600) ~/ 60;
  final seconds = total % 60;
  final mm = minutes.toString().padLeft(2, '0');
  final ss = seconds.toString().padLeft(2, '0');

  return hours > 0 ? '$hours:$mm:$ss' : '$mm:$ss';
}

/// A stat that may not exist yet (no previous contraction, nothing recorded).
String formatStat(Duration? duration) =>
    duration == null ? '—' : formatClock(duration);

String formatTimeOfDay(DateTime time) => DateFormat('h:mm a').format(time);

String formatSessionStart(DateTime time) =>
    DateFormat('EEE, MMM d · h:mm a').format(time);

String formatTrackedLength(BuildContext context, Duration duration) {
  final l10n = context.contractionL10n;

  if (duration.inSeconds < 60) {
    return l10n.contractionTrackedLengthUnderMinute;
  }

  if (duration.inHours >= 1) {
    return l10n.contractionTrackedLengthHours(
      duration.inHours,
      duration.inMinutes % 60,
    );
  }

  return l10n.contractionTrackedLengthMinutes(duration.inMinutes);
}

String contractionCountLabel(BuildContext context, int count) {
  final l10n = context.contractionL10n;

  return count == 1
      ? l10n.contractionCountOne
      : l10n.contractionCountOther(count);
}
