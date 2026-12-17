import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_category.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/provider/experience_presentation.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ExperienceCategoryFilters extends StatelessWidget {
  const ExperienceCategoryFilters({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final ExperienceCategory? selected;
  final ValueChanged<ExperienceCategory?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _FilterChip(
            label: l10n.experienceCategoryAll,
            selected: selected == null,
            onTap: () => onChanged(null),
          ),
          for (final category in ExperienceCategory.values)
            Padding(
              padding: const EdgeInsets.only(left: AppSpacing.tight),
              child: _FilterChip(
                label: category.localizedLabel(context),
                selected: selected == category,
                onTap: () => onChanged(category),
              ),
            ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      showCheckmark: false,
      labelStyle: context.text.labelMedium?.copyWith(
        color: selected
            ? context.colors.onPrimary
            : context.colors.textSecondary,
      ),
      backgroundColor: context.colors.card,
      selectedColor: context.colors.primary,
      side: BorderSide.none,
      shape: const StadiumBorder(),
    );
  }
}
