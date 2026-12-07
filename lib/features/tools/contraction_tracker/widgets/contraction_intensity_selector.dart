import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_intensity.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_presentation.dart';
import 'package:flutter/material.dart';

/// Mild, moderate or strong. Optional: tap the chosen one again to clear it.
class ContractionIntensitySelector extends StatelessWidget {
  const ContractionIntensitySelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final ContractionIntensity? selected;
  final ValueChanged<ContractionIntensity?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.tight,
      children: [
        for (final intensity in ContractionIntensity.values)
          ChoiceChip(
            label: Text(intensity.label),
            selected: selected == intensity,
            showCheckmark: false,
            onSelected: (isSelected) =>
                onChanged(isSelected ? intensity : null),
            labelStyle: context.text.labelMedium?.copyWith(
              color: selected == intensity
                  ? context.colors.onPrimary
                  : context.colors.textPrimary,
            ),
            selectedColor: context.colors.primary,
            backgroundColor: context.colors.card,
            side: BorderSide.none,
            shape: const StadiumBorder(),
          ),
      ],
    );
  }
}
