import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/experience_presentation.dart';
import 'package:flutter/material.dart';

class ExperienceCategoryField extends StatelessWidget {
  const ExperienceCategoryField({
    super.key,
    required this.selected,
    required this.onSelected,
    this.errorText,
  });

  final ExperienceCategory? selected;
  final ValueChanged<ExperienceCategory> onSelected;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpacing.tight,
          runSpacing: AppSpacing.tight,
          children: [
            for (final category in ExperienceCategory.values)
              ChoiceChip(
                avatar: Icon(category.icon, size: 18),
                label: Text(category.localizedLabel(context)),
                selected: selected == category,
                showCheckmark: false,
                onSelected: (_) => onSelected(category),
                labelStyle: context.text.labelMedium?.copyWith(
                  color: selected == category
                      ? context.colors.onPrimary
                      : context.colors.textPrimary,
                ),
                selectedColor: context.colors.primary,
                backgroundColor: context.colors.card,
                side: BorderSide.none,
                shape: const StadiumBorder(),
              ),
          ],
        ),
        if (errorText != null) ...[
          const SizedBox(height: AppSpacing.tight),
          Text(
            errorText!,
            style: context.text.labelSmall?.copyWith(
              color: Theme.of(context).colorScheme.error,
            ),
          ),
        ],
      ],
    );
  }
}
