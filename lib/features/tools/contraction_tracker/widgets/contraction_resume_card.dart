import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_session.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_formatters.dart';

import 'package:flutter/material.dart';

/// Shown instead of the start card when a session is still open, so an
/// interrupted session is never lost.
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
    return Container(
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: BoxDecoration(
        color: context.colors.primarySoft.withValues(alpha: 0.35),
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('A session is in progress', style: context.text.titleLarge),
          const SizedBox(height: AppSpacing.tight),
          Text(
            'Started ${formatSessionStart(session.startedAt)} · ${contractionCountLabel(session.contractionCount)} so far',
            style: context.text.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.standard),
          FilledButton(
            onPressed: onContinue,
            child: const Text('Continue tracking'),
          ),
        ],
      ),
    );
  }
}
