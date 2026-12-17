import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/presentation/utils/calm_formatters.dart';
import 'package:bloom/features/support/features/calm_space/presentation/utils/calm_practice_presentation.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_practice_image.dart';
import 'package:flutter/material.dart';

class CalmPracticeHeader extends StatelessWidget {
  const CalmPracticeHeader({super.key, required this.practice});

  final CalmPractice practice;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CalmPracticeImage(
          practiceId: practice.id,
          size: 180,
          width: double.infinity,
          radius: 28,
        ),
        const SizedBox(height: AppSpacing.group),
        Text(
          practice.id.localizedTitle(context),
          style: context.text.headlineMedium,
        ),
        const SizedBox(height: 2),
        Text(
          practice.id.localizedDescription(context),
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        const SizedBox(height: AppSpacing.standard),
        Wrap(
          spacing: AppSpacing.tight,
          children: [
            _InfoChip(
              icon: Icons.schedule_rounded,
              label: practiceMeta(context, practice).split(' · ').first,
            ),
            _InfoChip(
              icon: Icons.format_list_numbered_rounded,
              label: stepCountLabel(context, practice.steps.length),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.standard),
        Text(
          practice.description,
          style: context.text.bodyLarge?.copyWith(height: 1.6),
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: context.colors.primary),
          const SizedBox(width: 6),
          Text(label, style: context.text.labelMedium),
        ],
      ),
    );
  }
}
