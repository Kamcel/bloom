import 'package:bloom/features/tools/preparation_checklist/presentation/widgets/preparation_checklist_progress.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';

/// The small line at the bottom of a tool card. Pure functions, so the wording
/// can be tested and changed in one place.

String careCircleStatus(int saved) {
  if (saved == 0) return 'Add the people you trust';
  return '$saved of ${SafetyCircleSlot.values.length} saved';
}

String checklistStatus(ChecklistProgress progress) {
  if (progress.total == 0) return 'Start your list';
  if (progress.isComplete) return 'All done';
  return '${progress.completed} of ${progress.total} ticked off';
}

/// [formattedDueDate] is null when there are no usable dating answers yet.
String dueDateStatus(String? formattedDueDate) {
  if (formattedDueDate == null) return 'Add your dates';
  return 'Due $formattedDueDate';
}

/// Shown on tools that don't have a screen yet.
const String comingSoonStatus = 'Coming soon';
