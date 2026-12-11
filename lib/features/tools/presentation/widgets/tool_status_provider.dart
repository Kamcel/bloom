import 'package:bloom/core/utils/date_util.dart';

import 'package:bloom/features/tools/due_date_calculator/domain/services/due_date_calculator_service.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/providers/due_date_calculator_provider.dart';
import 'package:bloom/features/tools/preparation_checklist/presentation/provider/preparation_checklist_provider.dart';

import 'package:bloom/features/tools/preparation_checklist/presentation/widgets/preparation_checklist_progress.dart';

import 'package:bloom/features/tools/presentation/widgets/tool_status_text.dart';
import 'package:bloom/features/tools/safety_circle/presentation/provider/safety_circle_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The status line for a tool card, taken from that tool's own data.
///
/// - care-circle: the saved contacts stream
/// - birth-preparation-checklist: the checklist progress stream
/// - due-date-calculator: the saved pregnancy, run through the calculator
///
/// Returns null while data is loading or for tools that have no data layer
/// yet, and the card shows its fallback line. Each card watches only its own
/// tool, so one tool changing doesn't rebuild the others.
final toolStatusProvider = Provider.family<String?, String>((ref, toolId) {
  switch (toolId) {
    case 'care-circle':
      final contacts = ref.watch(safetyCircleContactsProvider()).value;
      return contacts == null ? null : careCircleStatus(contacts.length);

    case 'birth-preparation-checklist':
      final items = ref.watch(preparationChecklistItemsProvider).value;
      return items == null
          ? null
          : checklistStatus(ChecklistProgress.of(items));

    case 'due-date-calculator':
      final asyncRecord = ref.watch(dueDateCalculatorPregnancyProvider);
      if (!asyncRecord.hasValue) return null;

      final record = asyncRecord.value;
      if (record == null) return dueDateStatus(null);

      try {
        final result = DueDateCalculatorService.calculate(record);
        return dueDateStatus(result?.edd.dateFormat());
      } catch (_) {
        // Saved answers the calculator can't use. Same message as "no dates".
        return dueDateStatus(null);
      }

    default:
      return null;
  }
});
