import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

extension MoodTypePresentation on MoodType {
  String get label => switch (this) {
    MoodType.good => 'Good',
    MoodType.calm => 'Calm',
    MoodType.okay => 'Okay',
    MoodType.worried => 'Worried',
    MoodType.anxious => 'Anxious',
    MoodType.sad => 'Sad',
  };

  String localizedLabel(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return switch (this) {
      MoodType.good => l10n.moodGood,
      MoodType.calm => l10n.moodCalm,
      MoodType.okay => l10n.moodOkay,
      MoodType.worried => l10n.moodWorried,
      MoodType.anxious => l10n.moodAnxious,
      MoodType.sad => l10n.moodSad,
    };
  }

  String get imageAsset => switch (this) {
    MoodType.good => 'assets/images/mood_images/happy.webp',
    MoodType.calm => 'assets/images/mood_images/calm.webp',
    MoodType.okay => 'assets/images/mood_images/okay.webp',
    MoodType.worried => 'assets/images/mood_images/overwhelmed.webp',
    MoodType.anxious => 'assets/images/mood_images/anxious.webp',
    MoodType.sad => 'assets/images/mood_images/sad.webp',
  };

  Color color(BuildContext context) => switch (this) {
    MoodType.good => const Color(0xFFF4D06F),
    MoodType.calm => const Color(0xFFA8BBA8),
    MoodType.okay => const Color(0xFFC9B9DE),
    MoodType.worried => const Color(0xFFF0B98D),
    MoodType.anxious => const Color(0xFFB77B9B),
    MoodType.sad => const Color(0xFF806B9B),
  };

  bool get offersSupport =>
      this == MoodType.worried ||
      this == MoodType.anxious ||
      this == MoodType.sad;
}
