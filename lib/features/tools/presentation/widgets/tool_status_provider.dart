import 'package:bloom/core/utils/date_util.dart';
import 'package:bloom/features/tools/due_date_calculator/domain/services/due_date_calculator_service.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/providers/due_date_calculator_provider.dart';
import 'package:bloom/features/tools/preparation_checklist/presentation/provider/preparation_checklist_provider.dart';
import 'package:bloom/features/tools/preparation_checklist/presentation/widgets/preparation_checklist_progress.dart';
import 'package:bloom/features/tools/presentation/widgets/tool_status_text.dart';
import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';
import 'package:bloom/features/tools/safety_circle/presentation/provider/safety_circle_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final toolStatusProvider = Provider.family<ToolCardStatus?, String>((
  ref,
  toolId,
) {
  switch (toolId) {
    case 'care-circle':
      final contacts = ref.watch(safetyCircleContactsProvider()).value;

      return contacts == null
          ? null
          : ToolCardStatus.careCircle(
              contacts.length,
              SafetyCircleSlot.values.length,
            );

    case 'birth-preparation-checklist':
      final items = ref.watch(preparationChecklistItemsProvider).value;

      return items == null
          ? null
          : ToolCardStatus.checklist(ChecklistProgress.of(items));

    case 'due-date-calculator':
      final asyncRecord = ref.watch(dueDateCalculatorPregnancyProvider);

      if (!asyncRecord.hasValue) return null;

      final record = asyncRecord.value;

      if (record == null) {
        return ToolCardStatus.dueDate(null);
      }

      try {
        final result = DueDateCalculatorService.calculate(record);
        return ToolCardStatus.dueDate(result?.edd.dateFormat());
      } catch (_) {
        return ToolCardStatus.dueDate(null);
      }

    default:
      return null;
  }
});
