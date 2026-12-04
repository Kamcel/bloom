import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/presentation/provider/journal_provider.dart';
import 'package:bloom/features/support/features/journals/presentation/screens/journal_entry_form_screen.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_privacy_note.dart';
import 'package:bloom/features/support/features/journals/utils/journal_entry_presentation.dart';
import 'package:bloom/features/support/features/journals/utils/journal_formatters.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class JournalEntryDetailScreen extends ConsumerWidget {
  const JournalEntryDetailScreen({super.key, required this.entry});

  /// The entry as it was when the screen opened.
  final JournalEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Re-read the live entry so the screen refreshes after an edit,
    // and fall back to the snapshot while loading or if it vanished.
    final live =
        ref
            .watch(journalEntriesProvider)
            .when(
              data: (entries) =>
                  entries.where((e) => e.id == entry.id).firstOrNull,
              loading: () => null,
              error: (_, __) => null,
            ) ??
        entry;

    return Scaffold(
      appBar: AppBar(
        title: const Text('The Journal'),
        actions: [
          IconButton(
            tooltip: 'Edit entry',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => JournalEntryFormScreen(entry: live),
              ),
            ),
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppInsets.screenHorizontal,
            AppSpacing.group,
            AppInsets.screenHorizontal,
            AppSpacing.breathing,
          ),
          children: [
            Text(live.displayTitle, style: context.text.headlineMedium),
            const SizedBox(height: AppSpacing.tight),
            Text(
              formatEntryTimestamp(live.createdAt),
              style: context.text.bodySmall,
            ),
            const SizedBox(height: AppSpacing.group),
            Text(
              live.body,
              style: context.text.bodyLarge?.copyWith(height: 1.8),
            ),
            const SizedBox(height: AppSpacing.breathing),
            const JournalPrivacyNote(),
          ],
        ),
      ),
    );
  }
}
