import 'package:bloom/core/theme/app_utils.dart';

import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_intensity.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_presentation.dart';
import 'package:flutter/material.dart';

/// Three bolts: 1 filled for mild, 2 moderate, 3 strong, none if not recorded.
class IntensityBolts extends StatelessWidget {
  const IntensityBolts({super.key, required this.intensity});

  final ContractionIntensity? intensity;

  @override
  Widget build(BuildContext context) {
    final filled = intensity?.bolts ?? 0;

    return Semantics(
      label: intensity == null
          ? 'Intensity not recorded'
          : '${intensity!.label} intensity',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 3; i++)
            Icon(
              Icons.bolt_rounded,
              size: 18,
              color: i < filled
                  ? context.colors.primary
                  : context.colors.textSecondary.withValues(alpha: 0.25),
            ),
        ],
      ),
    );
  }
}
