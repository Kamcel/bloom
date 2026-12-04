import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_face.dart';
import 'package:flutter/material.dart';

/// The mood illustration from assets/images/mood_images/. If the file is
/// missing it falls back to a drawn face, so a wrong filename never breaks
/// the screen. Every place that shows a mood face uses this widget.
class MoodImage extends StatelessWidget {
  const MoodImage({super.key, required this.mood, this.size = 64});

  final MoodType mood;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Image.asset(
        mood.imageAsset,
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) =>
            _FaceFallback(mood: mood, size: size),
      ),
    );
  }
}

class _FaceFallback extends StatelessWidget {
  const _FaceFallback({required this.mood, required this.size});

  final MoodType mood;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: mood.color(context).withValues(alpha: 0.45),
      ),
      child: MoodFace(mood: mood, size: size * 0.62),
    );
  }
}
