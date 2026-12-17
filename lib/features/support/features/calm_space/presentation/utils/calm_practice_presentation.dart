import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

extension CalmPracticeIdPresentation on CalmPracticeId {
  String? get imageAsset => switch (this) {
    CalmPracticeId.deepBellyBreathing =>
      'assets/images/calm_space_images/deep_belly_breathing.webp',
    CalmPracticeId.bodyScanRelaxation =>
      'assets/images/calm_space_images/body_scan_relaxation.webp',
    CalmPracticeId.selfCompassion =>
      'assets/images/calm_space_images/self_compassion.webp',
    CalmPracticeId.prenatalYogaNidra =>
      'assets/images/calm_space_images/prenatal_yoga_nidra.webp',
    CalmPracticeId.progressiveMuscleRelaxation =>
      'assets/images/calm_space_images/progressive_muscle_relaxation.webp',
  };

  IconData get icon => switch (this) {
    CalmPracticeId.deepBellyBreathing => Icons.air_rounded,
    CalmPracticeId.bodyScanRelaxation => Icons.self_improvement_rounded,
    CalmPracticeId.selfCompassion => Icons.favorite_border_rounded,
    CalmPracticeId.prenatalYogaNidra => Icons.bedtime_outlined,
    CalmPracticeId.progressiveMuscleRelaxation => Icons.spa_outlined,
  };

  String localizedTitle(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return switch (this) {
      CalmPracticeId.deepBellyBreathing => l10n.calmPracticeBreathingTitle,
      CalmPracticeId.bodyScanRelaxation => l10n.calmPracticeBodyScanTitle,
      CalmPracticeId.selfCompassion => l10n.calmPracticeSelfCompassionTitle,
      CalmPracticeId.prenatalYogaNidra => l10n.calmPracticeYogaNidraTitle,
      CalmPracticeId.progressiveMuscleRelaxation =>
        l10n.calmPracticeMuscleRelaxationTitle,
    };
  }

  String localizedTagline(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return switch (this) {
      CalmPracticeId.deepBellyBreathing => l10n.calmPracticeBreathingTagline,
      CalmPracticeId.bodyScanRelaxation => l10n.calmPracticeBodyScanTagline,
      CalmPracticeId.selfCompassion => l10n.calmPracticeSelfCompassionTagline,
      CalmPracticeId.prenatalYogaNidra => l10n.calmPracticeYogaNidraTagline,
      CalmPracticeId.progressiveMuscleRelaxation =>
        l10n.calmPracticeMuscleRelaxationTagline,
    };
  }

  String localizedDescription(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return switch (this) {
      CalmPracticeId.deepBellyBreathing =>
        l10n.calmPracticeBreathingDescription,
      CalmPracticeId.bodyScanRelaxation => l10n.calmPracticeBodyScanDescription,
      CalmPracticeId.selfCompassion =>
        l10n.calmPracticeSelfCompassionDescription,
      CalmPracticeId.prenatalYogaNidra => l10n.calmPracticeYogaNidraDescription,
      CalmPracticeId.progressiveMuscleRelaxation =>
        l10n.calmPracticeMuscleRelaxationDescription,
    };
  }

  Color color(BuildContext context) => switch (this) {
    CalmPracticeId.deepBellyBreathing => AppColor.softSage,
    CalmPracticeId.bodyScanRelaxation => AppColor.deepLavender,
    CalmPracticeId.selfCompassion => AppColor.mutedRose,
    CalmPracticeId.prenatalYogaNidra => context.colors.primarySoft,
    CalmPracticeId.progressiveMuscleRelaxation => context.colors.secondary,
  };
}
