import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_view_provider.dart';
import 'package:flutter/material.dart';

/// How each mood looks and reads. The faces themselves are drawn in MoodFace.
extension MoodKindPresentation on MoodKind {
  String get label => switch (this) {
    MoodKind.good => 'Good',
    MoodKind.calm => 'Calm',
    MoodKind.okay => 'Okay',
    MoodKind.worried => 'Worried',
    MoodKind.anxious => 'Anxious',
    MoodKind.sad => 'Sad',
  };

  /// Soft palette colours only, so the screen stays calm and on-brand.
  Color color(BuildContext context) => switch (this) {
    MoodKind.good => AppColor.softSage,
    MoodKind.calm => AppColor.deepLavender,
    MoodKind.okay => context.colors.primarySoft,
    MoodKind.worried => AppColor.mutedRose,
    MoodKind.anxious => AppColor.primaryDeep,
    MoodKind.sad => AppColor.deepPlum,
  };

  /// Worried, anxious and sad get a gentle, dismissible offer of support.
  bool get offersSupport =>
      this == MoodKind.worried ||
      this == MoodKind.anxious ||
      this == MoodKind.sad;
}
