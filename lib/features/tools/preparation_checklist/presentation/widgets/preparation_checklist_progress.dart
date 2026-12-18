import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_category.dart';
import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_item.dart';
import 'package:bloom/l10n/app_localizations.dart';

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

  double get fraction => total == 0 ? 0 : completed / total;

  bool get isComplete => total > 0 && completed == total;

  bool get hasStarted => completed > 0;
}

Map<PreparationChecklistCategory, List<PreparationChecklistItem>>
groupByCategory(Iterable<PreparationChecklistItem> items) {
  final grouped =
      <PreparationChecklistCategory, List<PreparationChecklistItem>>{};

  for (final category in PreparationChecklistCategory.values) {
    final inCategory = items
        .where((item) => item.category == category)
        .toList(growable: false);

    if (inCategory.isNotEmpty) {
      grouped[category] = inCategory;
    }
  }

  return grouped;
}

String encouragementFor(AppLocalizations l10n, ChecklistProgress progress) {
  if (progress.total == 0) {
    return l10n.checklistEncouragementEmpty;
  }

  if (progress.isComplete) {
    return l10n.checklistEncouragementComplete;
  }

  if (!progress.hasStarted) {
    return l10n.checklistEncouragementStart;
  }

  if (progress.fraction < 0.5) {
    return l10n.checklistEncouragementHalfway;
  }

  return l10n.checklistEncouragementAlmost;
}
