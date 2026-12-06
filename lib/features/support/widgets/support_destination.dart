import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

/// The five things the Support page offers. How each one looks lives here, so
/// the cards stay dumb and the screen only decides where each one goes.
enum SupportDestination {
  assessment,
  journal,
  calmSpace,
  moodTracker,
  sharedExperiences,
}

extension SupportDestinationPresentation on SupportDestination {
  String get title => switch (this) {
    SupportDestination.assessment => 'Pregnancy assessment',
    SupportDestination.journal => 'Journal',
    SupportDestination.calmSpace => 'Calm space',
    SupportDestination.moodTracker => 'Mood tracker',
    SupportDestination.sharedExperiences => 'Shared experiences',
  };

  /// One short line under the title on the four small cards.
  String get subtitle => switch (this) {
    SupportDestination.assessment =>
      'Tell us what’s on your mind and explore relevant information.',
    SupportDestination.journal => 'Your private thoughts',
    SupportDestination.calmSpace => 'Take a moment to breathe',
    SupportDestination.moodTracker => 'How are you feeling today?',
    SupportDestination.sharedExperiences => 'Stories from other women',
  };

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
