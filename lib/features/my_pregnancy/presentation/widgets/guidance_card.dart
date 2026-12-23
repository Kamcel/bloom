import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_info_content.dart';
import 'package:flutter/material.dart';

/// The week's advice. Always fully visible, because it can carry warning signs.
class GuidanceCard extends StatelessWidget {
  const GuidanceCard({super.key, required this.content});

  final PregnancyInfoContent content;

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF241A26);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(
        AppSpacing.standard,
        AppSpacing.standard,
        AppSpacing.standard,
        0,
      ),
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: const BoxDecoration(
        color: AppColor.pastelPink,
        borderRadius: AppRadius.featureAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            content.title,
            style: context.text.titleMedium?.copyWith(color: ink),
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(
            content.description,
            style: context.text.bodyMedium?.copyWith(color: ink),
          ),
        ],
      ),
    );
  }
}
