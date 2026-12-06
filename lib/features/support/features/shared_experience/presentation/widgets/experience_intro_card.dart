import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

/// The warm welcome at the top of the feed.
class ExperienceIntroCard extends StatelessWidget {
  const ExperienceIntroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: BoxDecoration(
        color: context.colors.primarySoft.withValues(alpha: 0.3),
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.diversity_1_outlined, size: 28, color: context.colors.primary),
          const SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pregnancy comes with questions.',
                  style: context.text.titleMedium,
                ),
                const SizedBox(height: AppSpacing.tight),
                Text(
                  'Sometimes hearing from another woman makes the journey feel a little less lonely.',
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
