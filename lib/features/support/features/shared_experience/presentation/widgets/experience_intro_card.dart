import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ExperienceIntroCard extends StatelessWidget {
  const ExperienceIntroCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: BoxDecoration(
        color: context.colors.primarySoft.withValues(alpha: 0.3),
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.diversity_1_outlined,
            size: 28,
            color: context.colors.primary,
          ),
          const SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.experienceFeedIntroTitle,
                  style: context.text.titleMedium,
                ),
                const SizedBox(height: AppSpacing.tight),
                Text(
                  l10n.experienceFeedIntroMessage,
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.textPrimary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
