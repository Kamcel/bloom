import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_summary.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_stat_tile.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class MoodStatsGrid extends StatelessWidget {
  const MoodStatsGrid({super.key, required this.summary});

  final MoodSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: MoodStatTile(
                label: l10n.moodHistoryCheckIns,
                value: '${summary.checkIns}',
              ),
            ),
            const SizedBox(width: AppSpacing.standard),
            Expanded(
              child: MoodStatTile(
                label: l10n.moodHistoryNotesWritten,
                value: '${summary.notesWritten}',
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.standard),
        Row(
          children: [
            Expanded(
              child: MoodStatTile(
                label: l10n.moodHistoryMostOften,
                value: summary.mostFrequent?.localizedLabel(context) ?? '—',
              ),
            ),
            const SizedBox(width: AppSpacing.standard),
            Expanded(
              child: MoodStatTile(
                label: l10n.moodHistoryLatest,
                value: summary.latest?.localizedLabel(context) ?? '—',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
