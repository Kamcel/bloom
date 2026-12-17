import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_image.dart';
import 'package:flutter/material.dart';

class MoodOptionTile extends StatelessWidget {
  const MoodOptionTile({
    super.key,
    required this.mood,
    required this.selected,
    required this.onTap,
  });

  final MoodType mood;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = mood.color(context);
    final label = mood.localizedLabel(context);

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: Material(
        color: selected ? color.withValues(alpha: 0.18) : context.colors.card,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardAll,
          side: BorderSide(
            color: selected ? color : Colors.transparent,
            width: 2,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.standard),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MoodImage(mood: mood),
                const SizedBox(height: AppSpacing.tight),
                Text(label, style: context.text.labelLarge),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
