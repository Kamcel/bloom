import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_category.dart';

class PreparationChecklistItem {
  const PreparationChecklistItem({
    required this.id,
    required this.category,
    required this.title,
    required this.description,
    this.suggestedTiming,
    this.isCompleted = false,
    this.completedAt,
  });

  /// Stable identifier used to associate an item with saved progress.
  final String id;

  final PreparationChecklistCategory category;
  final String title;
  final String description;
  final String? suggestedTiming;
  final bool isCompleted;
  final DateTime? completedAt;

  PreparationChecklistItem copyWith({
    bool? isCompleted,
    DateTime? completedAt,
    bool clearCompletedAt = false,
  }) {
    return PreparationChecklistItem(
      id: id,
      category: category,
      title: title,
      description: description,
      suggestedTiming: suggestedTiming,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: clearCompletedAt ? null : completedAt ?? this.completedAt,
    );
  }
}
