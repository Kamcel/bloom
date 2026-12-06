import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/widgets/support_destination.dart';
import 'package:flutter/material.dart';

/// Card 1 of 5, and the biggest. The assessment is the main way in.
class SupportAssessmentCard extends StatelessWidget {
  const SupportAssessmentCard({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const destination = SupportDestination.assessment;

    return Material(
      color: context.colors.primarySoft.withValues(alpha: 0.3),
      borderRadius: AppRadius.cardAll,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.group),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: destination.color(context).withValues(alpha: 0.2),
                    ),
                    child: Icon(
                      destination.icon,
                      color: context.colors.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.standard),
                  Expanded(
                    child: Text(
                      destination.title,
                      style: context.text.titleLarge,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.standard),
              Text(
                'Whatever is on your mind, you can talk about it here. Tell us what’s happening, and Bloom will help you explore relevant experiences, information and possible next steps.',
                style: context.text.bodyMedium?.copyWith(height: 1.5),
              ),
              const SizedBox(height: AppSpacing.standard),
              FilledButton(
                onPressed: onTap,
                child: const Text('View my assessments'),
              ),
              const SizedBox(height: AppSpacing.tight),
              Text(
                'Bloom doesn’t diagnose conditions or replace your midwife or doctor.',
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
