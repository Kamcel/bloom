import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_session.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_action_button.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_formatters.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_list_row.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_safety_note.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_stat_strip.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_timer_display.dart';

import 'package:flutter/material.dart';

/// The success view of the live timer. Everything it shows is worked out from
/// real timestamps and [now], so it stays right if the app was in the background.
class ContractionActiveContent extends StatelessWidget {
  const ContractionActiveContent({
    super.key,
    required this.session,
    required this.now,
    required this.isBusy,
    required this.onToggle,
    required this.onOpenContraction,
    required this.onEndSession,
  });

  static const int _recentShown = 5;

  final ContractionSession session;
  final DateTime now;
  final bool isBusy;
  final VoidCallback onToggle;
  final void Function(Contraction contraction, int number) onOpenContraction;
  final VoidCallback onEndSession;

  @override
  Widget build(BuildContext context) {
    final sorted = [...session.contractions]
      ..sort((a, b) => a.startedAt.compareTo(b.startedAt));
    final running = sorted.where((c) => !c.isCompleted).lastOrNull;
    final last = sorted.lastOrNull;

    final Duration elapsed;
    final String caption;
    if (running != null) {
      elapsed = now.difference(running.startedAt);
      caption = 'Contraction in progress';
    } else if (last != null) {
      elapsed = now.difference(last.startedAt);
      caption = 'since the last contraction started';
    } else {
      elapsed = Duration.zero;
      caption = 'Tap when a contraction begins';
    }

    // Newest first, each with its place in the session and its interval.
    final recent = [
      for (var i = sorted.length - 1; i >= 0; i--)
        (
          number: i + 1,
          contraction: sorted[i],
          interval: sorted[i].intervalFrom(i == 0 ? null : sorted[i - 1]),
        ),
    ].take(_recentShown).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppInsets.screenHorizontal,
        AppSpacing.standard,
        AppInsets.screenHorizontal,
        AppSpacing.breathing,
      ),
      children: [
        Center(
          child: Text(
            'Session ${formatClock(now.difference(session.startedAt))}',
            style: context.text.titleMedium?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.group),
        ContractionTimerDisplay(elapsed: elapsed, caption: caption),
        const SizedBox(height: AppSpacing.group),
        Center(
          child: ContractionActionButton(
            isContractionActive: running != null,
            isBusy: isBusy,
            onPressed: onToggle,
          ),
        ),
        const SizedBox(height: AppSpacing.group),
        ContractionStatStrip(
          count: session.contractionCount,
          averageDuration: session.averageDuration,
          averageInterval: session.averageInterval,
        ),
        const SizedBox(height: AppSpacing.standard),
        const ContractionSafetyNote(compact: true),
        if (recent.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.group),
          Text('Recent contractions', style: context.text.titleLarge),
          const SizedBox(height: AppSpacing.standard),
          for (final item in recent)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.tight),
              child: ContractionListRow(
                number: item.number,
                contraction: item.contraction,
                interval: item.interval,
                onTap: () => onOpenContraction(item.contraction, item.number),
              ),
            ),
        ],
        const SizedBox(height: AppSpacing.group),
        FilledButton(
          onPressed: running != null || isBusy ? null : onEndSession,
          child: const Text('End session'),
        ),
        const SizedBox(height: AppSpacing.tight),
        Text(
          running != null
              ? 'Stop the current contraction before ending the session.'
              : 'Leaving this screen keeps your session open. You can come back any time.',
          textAlign: TextAlign.center,
          style: context.text.bodySmall?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
