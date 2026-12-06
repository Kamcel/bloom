import 'package:bloom/features/support/features/shared_experience/data/models/experience_attribution.dart';
import 'package:intl/intl.dart';

String formatExperienceDate(DateTime date) =>
    DateFormat('MMM d, yyyy').format(date);

/// The name shown with a story. Anonymous unless a display name was chosen.
String attributionLabel(ExperienceAttribution attribution, String? displayName) {
  final name = displayName?.trim() ?? '';
  return attribution == ExperienceAttribution.named && name.isNotEmpty
      ? name
      : 'Anonymous';
}
