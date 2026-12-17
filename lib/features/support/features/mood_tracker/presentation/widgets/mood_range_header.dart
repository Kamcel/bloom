import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_range.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    final dateLabel = switch (range.kind) {
      MoodRangeKind.week =>
        '${DateFormat('MMM d', locale).format(range.start)} – '
            '${DateFormat('MMM d', locale).format(range.end)}',
      MoodRangeKind.month => DateFormat(
        'MMMM yyyy',
        locale,
      ).format(range.start),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<MoodRangeKind>(
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
              value: MoodRangeKind.week,
              label: Text(l10n.moodHistoryWeek),
            ),
            ButtonSegment(
              value: MoodRangeKind.month,
              label: Text(l10n.moodHistoryMonth),
            ),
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
                tooltip: l10n.moodHistoryPrevious,
                onPressed: onPrevious,
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    dateLabel,
                    style: context.text.titleMedium,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              IconButton(
                tooltip: l10n.moodHistoryNext,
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
