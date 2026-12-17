import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

enum SupportDestination {
  assessment,
  journal,
  calmSpace,
  moodTracker,
  sharedExperiences,
}

extension SupportDestinationPresentation on SupportDestination {
  String title(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return switch (this) {
      SupportDestination.assessment => l10n.supportAssessmentTitle,
      SupportDestination.journal => l10n.supportJournalTitle,
      SupportDestination.calmSpace => l10n.supportCalmSpaceTitle,
      SupportDestination.moodTracker => l10n.supportMoodTrackerTitle,
      SupportDestination.sharedExperiences =>
        l10n.supportSharedExperiencesTitle,
    };
  }

  String subtitle(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return switch (this) {
      SupportDestination.assessment => l10n.supportAssessmentDescription,
      SupportDestination.journal => l10n.supportJournalSubtitle,
      SupportDestination.calmSpace => l10n.supportCalmSpaceSubtitle,
      SupportDestination.moodTracker => l10n.supportMoodTrackerSubtitle,
      SupportDestination.sharedExperiences =>
        l10n.supportSharedExperiencesSubtitle,
    };
  }

  IconData get icon => switch (this) {
    SupportDestination.assessment => Icons.chat_bubble_outline_rounded,
    SupportDestination.journal => Icons.auto_stories_outlined,
    SupportDestination.calmSpace => Icons.spa_outlined,
    SupportDestination.moodTracker => Icons.mood_rounded,
    SupportDestination.sharedExperiences => Icons.diversity_1_outlined,
  };

  Color color(BuildContext context) => switch (this) {
    SupportDestination.assessment => context.colors.primary,
    SupportDestination.journal => AppColor.deepLavender,
    SupportDestination.calmSpace => AppColor.softSage,
    SupportDestination.moodTracker => AppColor.mutedRose,
    SupportDestination.sharedExperiences => context.colors.primarySoft,
  };
}
