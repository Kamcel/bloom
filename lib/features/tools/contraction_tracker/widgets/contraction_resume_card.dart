import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_session.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_formatters.dart';

import 'package:flutter/material.dart';

class ContractionResumeCard extends StatelessWidget {
  const ContractionResumeCard({
    super.key,
    required this.session,
    required this.onContinue,
  });

  final ContractionSession session;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final l10n = context.contractionL10n;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: BoxDecoration(
        color: context.colors.primarySoft.withValues(alpha: 0.35),
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.contractionSessionInProgress,
            style: context.text.titleLarge,
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(
            '${l10n.contractionStarted} '
            '${formatSessionStart(session.startedAt)} · '
            '${contractionCountLabel(context, session.contractionCount)}',
            style: context.text.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.standard),
          FilledButton(
            onPressed: onContinue,
            child: Text(l10n.contractionContinueTracking),
          ),
        ],
      ),
    );
  }
}
