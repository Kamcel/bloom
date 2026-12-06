import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:flutter/material.dart';

class CalmStepCard extends StatelessWidget {
  const CalmStepCard({
    super.key,
    required this.step,
    required this.position,
    required this.total,
  });

  final CalmPracticeStep step;

  /// 1-based, for "Step 2 of 6".
  final int position;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 200),
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Step $position of $total', style: context.text.labelSmall),
          const SizedBox(height: AppSpacing.standard),
          Text(step.title, style: context.text.titleLarge),
          const SizedBox(height: AppSpacing.standard),
          Text(
            step.instruction,
            style: context.text.bodyLarge?.copyWith(height: 1.7),
          ),
        ],
      ),
    );
  }
}
