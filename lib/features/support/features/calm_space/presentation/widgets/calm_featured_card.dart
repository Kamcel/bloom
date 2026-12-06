import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/presentation/utils/calm_formatters.dart';
import 'package:bloom/features/support/features/calm_space/presentation/utils/calm_practice_presentation.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_practice_image.dart';
import 'package:flutter/material.dart';

/// The one practice offered up front, like the "Tonight" card in the inspiration.
class CalmFeaturedCard extends StatelessWidget {
  const CalmFeaturedCard({
    super.key,
    required this.practice,
    required this.onBegin,
  });

  final CalmPractice practice;
  final VoidCallback onBegin;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: BoxDecoration(
        color: context.colors.primarySoft.withValues(alpha: 0.3),
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'A GENTLE PLACE TO START',
            style: context.text.labelSmall?.copyWith(letterSpacing: 1.2),
          ),
          const SizedBox(height: AppSpacing.standard),
          Row(
            children: [
              CalmPracticeImage(practiceId: practice.id, size: 72, radius: 22),
              const SizedBox(width: AppSpacing.standard),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(practice.title, style: context.text.titleLarge),
                    const SizedBox(height: 2),
                    Text(
                      '${practice.id.tagline} · ${practice.estimatedDurationMinutes} min',
                      style: context.text.bodySmall?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.standard),
          Text(
            practice.description,
            style: context.text.bodyMedium?.copyWith(height: 1.5),
          ),
          const SizedBox(height: AppSpacing.standard),
          FilledButton(onPressed: onBegin, child: Text('Begin · ${practiceMeta(practice)}')),
        ],
      ),
    );
  }
}
