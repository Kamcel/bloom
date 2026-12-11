import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_category.dart';
import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_item.dart';

/// How many items are ticked off. Pure Dart, so it can be tested alone.
///
/// This is only about getting organised. It says nothing about medical
/// readiness for birth, and the wording on screen must not suggest it does.
class ChecklistProgress {
  const ChecklistProgress({required this.completed, required this.total});

  factory ChecklistProgress.of(Iterable<PreparationChecklistItem> items) {
    var completed = 0;
    var total = 0;
    for (final item in items) {
      total++;
      if (item.isCompleted) completed++;
    }
    return ChecklistProgress(completed: completed, total: total);
  }

  final int completed;
  final int total;

  int get remaining => total - completed;

  /// 0.0 to 1.0. An empty list counts as 0, never as complete.
  double get fraction => total == 0 ? 0 : completed / total;

  bool get isComplete => total > 0 && completed == total;

  bool get hasStarted => completed > 0;
}

/// Items grouped by category in enum order. Categories with no items are
/// left out, so a category that has no content yet never shows an empty card.
Map<PreparationChecklistCategory, List<PreparationChecklistItem>>
groupByCategory(Iterable<PreparationChecklistItem> items) {
  final grouped = <PreparationChecklistCategory, List<PreparationChecklistItem>>{};

  for (final category in PreparationChecklistCategory.values) {
    final inCategory = items
        .where((item) => item.category == category)
        .toList(growable: false);
    if (inCategory.isNotEmpty) grouped[category] = inCategory;
  }
  return grouped;
}

/// One gentle line for the progress card. Never pressures, never scolds.
String encouragementFor(ChecklistProgress progress) {
  if (progress.total == 0) return 'Your checklist will appear here.';
  if (progress.isComplete) return 'Everything is ticked off. Well done.';
  if (!progress.hasStarted) {
    return 'There’s no rush. Start with whatever feels easiest.';
  }
  if (progress.fraction < 0.5) {
    return 'A lovely start. Take it one step at a time.';
  }
  return 'You’re well on your way.';
}
