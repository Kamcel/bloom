import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_summary.dart';

import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_stat_tile.dart';
import 'package:flutter/material.dart';

/// Four plain facts about the period. No scores, no streaks.
class MoodStatsGrid extends StatelessWidget {
  const MoodStatsGrid({super.key, required this.summary});

  final MoodSummary summary;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: MoodStatTile(
                label: 'Check-ins',
                value: '${summary.checkIns}',
              ),
            ),
            const SizedBox(width: AppSpacing.standard),
            Expanded(
              child: MoodStatTile(
                label: 'Notes written',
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
                label: 'Most often',
                value: summary.mostFrequent?.label ?? '—',
              ),
            ),
            const SizedBox(width: AppSpacing.standard),
            Expanded(
              child: MoodStatTile(
                label: 'Latest',
                value: summary.latest?.label ?? '—',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
