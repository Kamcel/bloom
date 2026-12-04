import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_view_provider.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_face.dart';
import 'package:flutter/material.dart';

/// A mood face on its soft colour circle. Used by the picker, the saved
/// screen and the history list.
class MoodFaceBadge extends StatelessWidget {
  const MoodFaceBadge({super.key, required this.kind, this.size = 64});

  final MoodKind kind;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: kind.color(context).withValues(alpha: 0.45),
      ),
      child: MoodFace(kind: kind, size: size * 0.62),
    );
  }
}
