import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:intl/intl.dart';

String calmGreeting(DateTime now) {
  if (now.hour < 12) return 'Good morning';
  if (now.hour < 17) return 'Good afternoon';
  return 'Good evening';
}

String stepCountLabel(int count) => count == 1 ? '1 step' : '$count steps';

/// "3 min · 6 steps"
String practiceMeta(CalmPractice practice) =>
    '${practice.estimatedDurationMinutes} min · ${stepCountLabel(practice.steps.length)}';

String formatSessionLength(Duration duration) =>
    duration.inSeconds < 60 ? 'Under a minute' : '${duration.inMinutes} min';

String formatSessionDate(DateTime date) =>
    DateFormat('EEE, MMM d · h:mm a').format(date);
