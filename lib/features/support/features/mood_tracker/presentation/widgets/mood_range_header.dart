import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_range.dart';
import 'package:flutter/material.dart';

/// Week / Month switch plus the previous / next period arrows.
class MoodRangeHeader extends StatelessWidget {
  const MoodRangeHeader({
    super.key,
    required this.range,
    required this.onKindChanged,
    required this.onPrevious,
    required this.onNext,
  });

  final MoodDateRange range;
  final ValueChanged<MoodRangeKind> onKindChanged;
  final VoidCallback onPrevious;

  /// Null when the period already contains today.
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<MoodRangeKind>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: MoodRangeKind.week, label: Text('Week')),
            ButtonSegment(value: MoodRangeKind.month, label: Text('Month')),
          ],
          selected: {range.kind},
          onSelectionChanged: (selection) => onKindChanged(selection.first),
        ),
        const SizedBox(height: AppSpacing.standard),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.tight),
          decoration: BoxDecoration(
            color: context.colors.card,
            borderRadius: AppRadius.cardAll,
          ),
          child: Row(
            children: [
              IconButton(
                tooltip: 'Previous',
                onPressed: onPrevious,
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              Expanded(
                child: Center(
                  child: Text(range.label, style: context.text.titleMedium),
                ),
              ),
              IconButton(
                tooltip: 'Next',
                onPressed: onNext,
                icon: const Icon(Icons.chevron_right_rounded),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
