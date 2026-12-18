import 'package:bloom/features/tools/preparation_checklist/presentation/widgets/preparation_checklist_progress.dart';

class ToolCardStatus {
  const ToolCardStatus({required this.type, this.count, this.total, this.date});

  const ToolCardStatus.comingSoon()
    : type = ToolStatusType.comingSoon,
      count = null,
      total = null,
      date = null;

  const ToolCardStatus.open()
    : type = ToolStatusType.open,
      count = null,
      total = null,
      date = null;

  final ToolStatusType type;
  final int? count;
  final int? total;
  final String? date;

  factory ToolCardStatus.careCircle(int saved, int total) {
    return ToolCardStatus(
      type: saved == 0
          ? ToolStatusType.careCircleEmpty
          : ToolStatusType.careCircleSaved,
      count: saved,
      total: total,
    );
  }

  factory ToolCardStatus.checklist(ChecklistProgress progress) {
    if (progress.total == 0) {
      return const ToolCardStatus(type: ToolStatusType.checklistEmpty);
    }

    if (progress.isComplete) {
      return const ToolCardStatus(type: ToolStatusType.checklistComplete);
    }

    return ToolCardStatus(
      type: ToolStatusType.checklistProgress,
      count: progress.completed,
      total: progress.total,
    );
  }

  factory ToolCardStatus.dueDate(String? formattedDate) {
    return ToolCardStatus(
      type: formattedDate == null
          ? ToolStatusType.dueDateEmpty
          : ToolStatusType.dueDate,
      date: formattedDate,
    );
  }
}

enum ToolStatusType {
  comingSoon,
  open,
  careCircleEmpty,
  careCircleSaved,
  checklistEmpty,
  checklistComplete,
  checklistProgress,
  dueDateEmpty,
  dueDate,
}
