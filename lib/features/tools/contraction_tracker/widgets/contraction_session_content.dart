import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_session.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_formatters.dart';

import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_safety_note.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_stat_strip.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_timeline.dart';
import 'package:flutter/material.dart';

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
    final l10n = context.contractionL10n;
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
            l10n.contractionTrackedFor(
              formatTrackedLength(context, end.difference(session.startedAt)),
            ),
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
              l10n.contractionNoRecordedItems,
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
                  l10n.contractionDuration,
                  textAlign: TextAlign.right,
                  style: context.text.labelSmall,
                ),
              ),
              const SizedBox(width: 64),
              Expanded(
                child: Text(
                  l10n.contractionInterval,
                  style: context.text.labelSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.tight),
          ContractionTimeline(
            contractions: completed,
            onTap: onOpenContraction,
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(
            l10n.contractionTapToEdit,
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
