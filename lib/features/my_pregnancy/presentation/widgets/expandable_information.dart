import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_info_content.dart';
import 'package:flutter/material.dart';

class ExpandableInformation extends StatelessWidget {
  const ExpandableInformation({
    super.key,
    required this.title,
    required this.icon,
    required this.content,
    required this.fallback,
  });

  final String title;
  final IconData icon;
  final PregnancyInfoContent? content;
  final String fallback;

  @override
  Widget build(BuildContext context) {
    final description = content?.description ?? fallback;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.standard,
        vertical: AppSpacing.tight,
      ),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: ExpansionTile(
        leading: Icon(icon, color: context.colors.primary),
        title: Text(title, style: context.text.titleSmall),
        childrenPadding: const EdgeInsets.fromLTRB(
          AppSpacing.standard,
          0,
          AppSpacing.standard,
          AppSpacing.standard,
        ),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              description,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.textSecondary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
