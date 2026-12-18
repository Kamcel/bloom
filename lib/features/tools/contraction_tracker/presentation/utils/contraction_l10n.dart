import 'package:bloom/l10n/app_localizations.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_intensity.dart';
import 'package:flutter/widgets.dart';

extension ContractionL10n on BuildContext {
  AppLocalizations get contractionL10n => AppLocalizations.of(this)!;
}

extension ContractionIntensityL10n on ContractionIntensity {
  String localizedLabel(BuildContext context) {
    final l10n = context.contractionL10n;

    return switch (this) {
      ContractionIntensity.mild => l10n.contractionIntensityMild,
      ContractionIntensity.moderate => l10n.contractionIntensityModerate,
      ContractionIntensity.strong => l10n.contractionIntensityStrong,
    };
  }
}
