import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_image.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MoodEntryTile extends StatelessWidget {
  const MoodEntryTile({super.key, required this.entry, required this.onDelete});

  final MoodEntry entry;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final note = entry.note?.trim() ?? '';

    return Container(
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MoodImage(mood: entry.mood, size: 48),
          const SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.mood.localizedLabel(context),
                  style: context.text.titleMedium,
                ),
                Text(
                  DateFormat('EEEE, d MMM', locale).format(moodEntryDay(entry)),
                  style: context.text.labelSmall,
                ),
                if (note.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.tight),
                  Text(note, style: context.text.bodySmall),
                ],
              ],
            ),
          ),
          PopupMenuButton<_EntryAction>(
            tooltip: l10n.moodHistoryMore,
            onSelected: (_) => onDelete(),
            itemBuilder: (_) => [
              PopupMenuItem(
                value: _EntryAction.delete,
                child: Text(l10n.moodHistoryDelete),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

enum _EntryAction { delete }
