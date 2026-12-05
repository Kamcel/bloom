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

  /// The mood's colour, used by the heatmap, calendar, chart and tiles.
  /// Soft tones: sage, lavender, rose and purple come from Bloom's palette;
  /// yellow (good) and peach (worried) are extra warm tones for readability.
  /// Edit the six values here and everything follows.
  Color color(BuildContext context) => switch (this) {
    MoodType.good => const Color(0xFFF4D06F), // soft yellow
    MoodType.calm => const Color(0xFFA8BBA8), // soft green
    MoodType.okay => const Color(0xFFC9B9DE), // soft lavender
    MoodType.worried => const Color(0xFFF0B98D), // soft peach
    MoodType.anxious => const Color(0xFFB77B9B), // deep rose
    MoodType.sad => const Color(0xFF806B9B), // muted purple
  };

  /// Worried, anxious and sad get a gentle, dismissible offer of support.
  bool get offersSupport =>
      this == MoodType.worried ||
      this == MoodType.anxious ||
      this == MoodType.sad;
}
