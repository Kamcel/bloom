import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:flutter/material.dart';

/// How each mood looks and reads.
extension MoodTypePresentation on MoodType {
  String get label => switch (this) {
    MoodType.good => 'Good',
    MoodType.calm => 'Calm',
    MoodType.okay => 'Okay',
    MoodType.worried => 'Worried',
    MoodType.anxious => 'Anxious',
    MoodType.sad => 'Sad',
  };

  /// ASSUMPTION: files are named after the enum value, as .png, e.g.
  /// assets/images/mood_images/worried.png. Change this one line if yours differ.
  String get imageAsset => switch (this) {
    MoodType.good => 'assets/images/mood_images/happy.png',
    MoodType.calm => 'assets/images/mood_images/calm.png',
    MoodType.okay => 'assets/images/mood_images/okay.png',
    MoodType.worried => 'assets/images/mood_images/overwhelmed.png',
    MoodType.anxious => 'assets/images/mood_images/anxious.png',
    MoodType.sad => 'assets/images/mood_images/sad.png',
  };

  /// Soft palette colours only, so the screen stays calm and on-brand.
  Color color(BuildContext context) => switch (this) {
    MoodType.good => AppColor.softSage,
    MoodType.calm => AppColor.deepLavender,
    MoodType.okay => context.colors.primarySoft,
    MoodType.worried => AppColor.mutedRose,
    MoodType.anxious => AppColor.primaryDeep,
    MoodType.sad => AppColor.deepPlum,
  };

  /// Worried, anxious and sad get a gentle, dismissible offer of support.
  bool get offersSupport =>
      this == MoodType.worried ||
      this == MoodType.anxious ||
      this == MoodType.sad;
}
