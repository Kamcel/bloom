import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:flutter/material.dart';

/// How each practice looks. Pictures: set [imageAsset] for a practice and the
/// placeholder icon is replaced everywhere it appears.
extension CalmPracticeIdPresentation on CalmPracticeId {
  /// SWAP: return the picture for each practice once you have them, e.g.
  /// 'assets/images/calm_images/deep_belly_breathing.png'. While null, the
  /// placeholder icon below is shown. Remember to add the folder to pubspec.
  String? get imageAsset => switch (this) {
    CalmPracticeId.deepBellyBreathing => null,
    CalmPracticeId.bodyScanRelaxation => null,
    CalmPracticeId.selfCompassion => null,
    CalmPracticeId.prenatalYogaNidra => null,
    CalmPracticeId.progressiveMuscleRelaxation => null,
  };

  /// The placeholder icon.
  IconData get icon => switch (this) {
    CalmPracticeId.deepBellyBreathing => Icons.air_rounded,
    CalmPracticeId.bodyScanRelaxation => Icons.self_improvement_rounded,
    CalmPracticeId.selfCompassion => Icons.favorite_border_rounded,
    CalmPracticeId.prenatalYogaNidra => Icons.bedtime_outlined,
    CalmPracticeId.progressiveMuscleRelaxation => Icons.spa_outlined,
  };

  /// A short line under the title, like "Steady focus" in the inspiration.
  String get tagline => switch (this) {
    CalmPracticeId.deepBellyBreathing => 'Slow, steady breathing',
    CalmPracticeId.bodyScanRelaxation => 'Head-to-toe softening',
    CalmPracticeId.selfCompassion => 'Kind, quiet reflection',
    CalmPracticeId.prenatalYogaNidra => 'Guided deep rest',
    CalmPracticeId.progressiveMuscleRelaxation => 'Let tension go, bit by bit',
  };

  Color color(BuildContext context) => switch (this) {
    CalmPracticeId.deepBellyBreathing => AppColor.softSage,
    CalmPracticeId.bodyScanRelaxation => AppColor.deepLavender,
    CalmPracticeId.selfCompassion => AppColor.mutedRose,
    CalmPracticeId.prenatalYogaNidra => context.colors.primarySoft,
    CalmPracticeId.progressiveMuscleRelaxation => context.colors.secondary,
  };
}
