import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class ExperienceTagChips extends StatelessWidget {
  const ExperienceTagChips({super.key, required this.tags, this.max});

  final List<String> tags;

  /// Show at most this many. Null shows all.
  final int? max;

  @override
  Widget build(BuildContext context) {
    final shown = max == null ? tags : tags.take(max!).toList();

    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final tag in shown)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: context.colors.background,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text('#$tag', style: context.text.labelSmall),
          ),
      ],
    );
  }
}
