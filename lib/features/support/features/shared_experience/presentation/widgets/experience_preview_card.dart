import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_submission.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_attribution_badge.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_category_pill.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ExperiencePreviewCard extends StatelessWidget {
  const ExperiencePreviewCard({super.key, required this.submission});

  final ExperienceSubmission submission;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ExperienceCategoryPill(category: submission.category),
              const Spacer(),
              Text(l10n.experiencePreviewLabel, style: context.text.labelSmall),
            ],
          ),
          const SizedBox(height: AppSpacing.standard),
          Text(submission.title, style: context.text.titleLarge),
          const SizedBox(height: AppSpacing.tight),
          Text(
            submission.story,
            style: context.text.bodyMedium?.copyWith(height: 1.6),
          ),
          const SizedBox(height: AppSpacing.standard),
          ExperienceAttributionBadge(
            attribution: submission.attribution,
            displayName: submission.displayName,
          ),
        ],
      ),
    );
  }
}
