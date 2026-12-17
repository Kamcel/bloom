import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_entry_card.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_section_heading.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class JournalEntryList extends StatelessWidget {
  const JournalEntryList({
    super.key,
    required this.entries,
    required this.isFiltered,
    required this.showAll,
    required this.onToggleShowAll,
    required this.onOpenEntry,
    required this.onDeleteEntry,
  });

  static const int collapsedCount = 3;

  final List<JournalEntry> entries;
  final bool isFiltered;
  final bool showAll;
  final VoidCallback onToggleShowAll;
  final ValueChanged<JournalEntry> onOpenEntry;
  final Future<bool> Function(JournalEntry entry) onDeleteEntry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final canCollapse = entries.length > collapsedCount;
    final visible = showAll ? entries : entries.take(collapsedCount).toList();

    return ListView(
      padding: const EdgeInsets.only(bottom: AppSpacing.breathing),
      children: [
        JournalSectionHeading(
          title: isFiltered
              ? l10n.journalSearchResults
              : l10n.journalRecentEntries,
          actionLabel: canCollapse
              ? (showAll ? l10n.journalShowLess : l10n.journalViewAll)
              : null,
          onAction: onToggleShowAll,
        ),
        const SizedBox(height: AppSpacing.standard),
        for (final entry in visible)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.standard),
            child: Dismissible(
              key: ValueKey(entry.id),
              direction: DismissDirection.endToStart,
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: AppSpacing.group),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: AppRadius.cardAll,
                ),
                child: const Icon(Icons.delete_outline, color: Colors.white),
              ),
              confirmDismiss: (_) => onDeleteEntry(entry),
              child: JournalEntryCard(
                entry: entry,
                onTap: () => onOpenEntry(entry),
              ),
            ),
          ),
      ],
    );
  }
}
