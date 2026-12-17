import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

Future<void> showMoodDaySheet(BuildContext context, MoodEntry entry) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) => _MoodDaySheet(entry: entry),
  );
}

class _MoodDaySheet extends StatelessWidget {
  const _MoodDaySheet({required this.entry});

  final MoodEntry entry;

  @override
  Widget build(BuildContext context) {
    final note = entry.note?.trim() ?? '';
    final locale = Localizations.localeOf(context).toString();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppInsets.screenHorizontal,
          0,
          AppInsets.screenHorizontal,
          AppSpacing.group,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MoodImage(mood: entry.mood, size: 88),
            const SizedBox(height: AppSpacing.standard),
            Text(
              entry.mood.localizedLabel(context),
              style: context.text.titleLarge,
            ),
            Text(
              DateFormat(
                'EEEE, d MMMM yyyy',
                locale,
              ).format(moodEntryDay(entry)),
              style: context.text.bodySmall,
            ),
            if (note.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.standard),
              Text(note, textAlign: TextAlign.center),
            ],
          ],
        ),
      ),
    );
  }
}
