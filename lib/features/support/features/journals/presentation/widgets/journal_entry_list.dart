import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_entry_card.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_section_heading.dart';
import 'package:flutter/material.dart';

/// The success view. Receives entries that are already filtered, and decides
/// only how many to show.
class JournalEntryList extends StatelessWidget {
  const JournalEntryList({
    super.key,
    required this.entries,
    required this.isFiltered,
    required this.showAll,
    required this.onToggleShowAll,
    required this.onOpenEntry,
  });

  static const int collapsedCount = 3;

  final List<JournalEntry> entries;
  final bool isFiltered;
  final bool showAll;
  final VoidCallback onToggleShowAll;
  final ValueChanged<JournalEntry> onOpenEntry;

  @override
  Widget build(BuildContext context) {
    final canCollapse = entries.length > collapsedCount;
    final visible = showAll ? entries : entries.take(collapsedCount).toList();

    return ListView(
      padding: const EdgeInsets.only(bottom: AppSpacing.breathing),
      children: [
        JournalSectionHeading(
          title: isFiltered ? 'Search results' : 'Recent entries',
          actionLabel: canCollapse
              ? (showAll ? 'Show less' : 'View all')
              : null,
          onAction: onToggleShowAll,
        ),
        const SizedBox(height: AppSpacing.standard),
        for (final entry in visible)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.standard),
            child: JournalEntryCard(
              entry: entry,
              onTap: () => onOpenEntry(entry),
            ),
          ),
      ],
    );
  }
}
