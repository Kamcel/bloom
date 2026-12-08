import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_session.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_formatters.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_safety_note.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_stat_strip.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_timeline.dart';

import 'package:flutter/material.dart';

/// The summary of one finished session. Serves as both "session summary"
/// (right after ending) and "session details" (from history).
class ContractionSessionContent extends StatelessWidget {
  const ContractionSessionContent({
    super.key,
    required this.session,
    required this.onOpenContraction,
  });

  final ContractionSession session;
  final void Function(Contraction contraction, int number) onOpenContraction;

  @override
  Widget build(BuildContext context) {
    final end = session.endedAt;
    final completed = session.completedContractions;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppInsets.screenHorizontal,
        AppSpacing.standard,
        AppInsets.screenHorizontal,
        AppSpacing.breathing,
      ),
      children: [
        Text(
          formatSessionStart(session.startedAt),
          style: context.text.headlineSmall,
        ),
        if (end != null) ...[
          const SizedBox(height: 2),
          Text(
            'Tracked for ${formatTrackedLength(end.difference(session.startedAt))}',
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.group),
        ContractionStatStrip(
          count: session.contractionCount,
          averageDuration: session.averageDuration,
          averageInterval: session.averageInterval,
        ),
        const SizedBox(height: AppSpacing.group),
        if (completed.isEmpty)
          Container(
            padding: const EdgeInsets.all(AppSpacing.group),
            decoration: BoxDecoration(
              color: context.colors.card,
              borderRadius: AppRadius.cardAll,
            ),
            child: Text(
              'No contractions were recorded in this session.',
              textAlign: TextAlign.center,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          )
        else ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  'Duration',
                  textAlign: TextAlign.right,
                  style: context.text.labelSmall,
                ),
              ),
              const SizedBox(width: 64),
              Expanded(child: Text('Interval', style: context.text.labelSmall)),
            ],
          ),
          const SizedBox(height: AppSpacing.tight),
          ContractionTimeline(
            contractions: completed,
            onTap: onOpenContraction,
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(
            'Tap a contraction to add details or correct a time.',
            textAlign: TextAlign.center,
            style: context.text.bodySmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.group),
        const ContractionSafetyNote(),
      ],
    );
  }
}
