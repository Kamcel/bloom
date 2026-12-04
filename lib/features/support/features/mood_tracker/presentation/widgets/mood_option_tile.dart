import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_view_provider.dart';

import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_face_badge.dart';
import 'package:flutter/material.dart';

class MoodOptionTile extends StatelessWidget {
  const MoodOptionTile({
    super.key,
    required this.kind,
    required this.selected,
    required this.onTap,
  });

  final MoodKind kind;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: kind.label,
      excludeSemantics: true,
      child: Material(
        color: selected
            ? kind.color(context).withValues(alpha: 0.18)
            : context.colors.card,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardAll,
          side: BorderSide(
            color: selected ? kind.color(context) : Colors.transparent,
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
                MoodFaceBadge(kind: kind),
                const SizedBox(height: AppSpacing.tight),
                Text(kind.label, style: context.text.labelLarge),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
