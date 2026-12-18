import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_intensity.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';

import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_presentation.dart';
import 'package:flutter/material.dart';

class IntensityBolts extends StatelessWidget {
  const IntensityBolts({super.key, required this.intensity});

  final ContractionIntensity? intensity;

  @override
  Widget build(BuildContext context) {
    final l10n = context.contractionL10n;
    final filled = intensity?.bolts ?? 0;

    return Semantics(
      label: intensity == null
          ? l10n.contractionIntensityNotRecorded
          : l10n.contractionIntensityDescription(
              intensity!.localizedLabel(context),
            ),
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
