import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_info_content.dart';
import 'package:flutter/material.dart';

class InformationCard extends StatelessWidget {
  const InformationCard({super.key, required this.content});

  final PregnancyInfoContent content;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.standard,
        vertical: AppSpacing.tight,
      ),
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(content.title, style: context.text.titleMedium),
          const SizedBox(height: AppSpacing.tight),
          Text(
            content.description,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
