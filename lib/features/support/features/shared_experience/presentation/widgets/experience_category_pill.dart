import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/experience_presentation.dart';
import 'package:flutter/material.dart';

class ExperienceCategoryPill extends StatelessWidget {
  const ExperienceCategoryPill({super.key, required this.category});

  final ExperienceCategory category;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: category.color(context).withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(category.icon, size: 14, color: context.colors.textPrimary),
          const SizedBox(width: 6),
          Text(
            category.localizedLabel(context),
            style: context.text.labelSmall,
          ),
        ],
      ),
    );
  }
}
