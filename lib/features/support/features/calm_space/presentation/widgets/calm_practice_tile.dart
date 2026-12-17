import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/presentation/utils/calm_formatters.dart';
import 'package:bloom/features/support/features/calm_space/presentation/utils/calm_practice_presentation.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_practice_image.dart';
import 'package:flutter/material.dart';

class CalmPracticeTile extends StatelessWidget {
  const CalmPracticeTile({
    super.key,
    required this.practice,
    required this.onTap,
  });

  final CalmPractice practice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.card,
      borderRadius: AppRadius.cardAll,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.standard),
          child: Row(
            children: [
              CalmPracticeImage(practiceId: practice.id),
              const SizedBox(width: AppSpacing.standard),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      practice.id.localizedTitle(context),
                      style: context.text.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${practice.id.localizedTagline(context)} · '
                      '${practiceMeta(context, practice)}',
                      style: context.text.bodySmall?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.info_outline_rounded,
                size: 20,
                color: context.colors.icon,
              ),
              Icon(Icons.chevron_right_rounded, color: context.colors.icon),
            ],
          ),
        ),
      ),
    );
  }
}
