import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:flutter/material.dart';

class MoodColorLegend extends StatelessWidget {
  const MoodColorLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.standard,
      runSpacing: AppSpacing.tight,
      children: [
        for (final mood in MoodType.values)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: mood.color(context),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                mood.localizedLabel(context),
                style: context.text.labelSmall,
              ),
            ],
          ),
      ],
    );
  }
}
