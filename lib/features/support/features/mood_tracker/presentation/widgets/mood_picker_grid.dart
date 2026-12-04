import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_option_tile.dart';
import 'package:flutter/material.dart';

/// The moods in rows of three. Built from rows rather than a fixed-ratio grid,
/// so large text sizes can't overflow the tiles.
class MoodPickerGrid extends StatelessWidget {
  const MoodPickerGrid({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  static const int _perRow = 3;

  final MoodType? selected;
  final ValueChanged<MoodType> onSelected;

  @override
  Widget build(BuildContext context) {
    final moods = MoodType.values;

    return Column(
      children: [
        for (var start = 0; start < moods.length; start += _perRow) ...[
          if (start > 0) const SizedBox(height: AppSpacing.tight),
          Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = start; i < start + _perRow; i++) ...[
                if (i > start) const SizedBox(width: AppSpacing.tight),
                Expanded(
                  child: i < moods.length
                      ? MoodOptionTile(
                          mood: moods[i],
                          selected: selected == moods[i],
                          onTap: () => onSelected(moods[i]),
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }
}
