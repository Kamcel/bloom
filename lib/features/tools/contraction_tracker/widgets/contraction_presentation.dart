import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_intensity.dart';

extension ContractionIntensityPresentation on ContractionIntensity {
  String get label => switch (this) {
    ContractionIntensity.mild => 'Mild',
    ContractionIntensity.moderate => 'Moderate',
    ContractionIntensity.strong => 'Strong',
  };

  /// How many of the three bolts are filled in the timeline.
  int get bolts => switch (this) {
    ContractionIntensity.mild => 1,
    ContractionIntensity.moderate => 2,
    ContractionIntensity.strong => 3,
  };
}
