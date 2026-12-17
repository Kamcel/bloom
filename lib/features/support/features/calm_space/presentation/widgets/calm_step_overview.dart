import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CalmStepOverview extends StatelessWidget {
  const CalmStepOverview({super.key, required this.steps});

  final List<CalmPracticeStep> steps;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.calmWhatYouWillDo, style: context.text.titleLarge),
        const SizedBox(height: AppSpacing.standard),
        for (final step in steps)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.tight),
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.standard),
              decoration: BoxDecoration(
                color: context.colors.card,
                borderRadius: AppRadius.cardAll,
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: context.colors.primarySoft.withValues(
                      alpha: 0.5,
                    ),
                    child: Text(
                      '${step.stepNumber}',
                      style: context.text.labelMedium,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.standard),
                  Expanded(
                    child: Text(step.title, style: context.text.bodyMedium),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
