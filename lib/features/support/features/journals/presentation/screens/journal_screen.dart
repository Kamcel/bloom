import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/presentation/controllers/journal_controller.dart';
import 'package:bloom/features/support/features/journals/presentation/provider/journal_provider.dart';
import 'package:bloom/features/support/features/journals/presentation/screens/journal_entry_detail_screen.dart';
import 'package:bloom/features/support/features/journals/presentation/screens/journal_entry_form_screen.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_empty_view.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_entry_list.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_error_view.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_filter.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_header.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_loading_view.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_search_field.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_type_filters.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Owns the filter and the "view all" toggle, and picks which state to show.
class JournalScreen extends ConsumerStatefulWidget {
  const JournalScreen({super.key});

  @override
  ConsumerState<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends ConsumerState<JournalScreen> {
  final _searchController = TextEditingController();

  JournalFilter _filter = const JournalFilter();
  bool _showAll = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openEditor() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const JournalEntryFormScreen()));
  }

  void _openEntry(JournalEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => JournalEntryDetailScreen(entry: entry)),
    );
  }

  Future<bool> _deleteEntry(JournalEntry entry) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete journal entry?'),
        content: const Text(
          'This journal entry will be permanetly deleted.'
          'You cannot undo this action',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (shouldDelete != true || context.mounted) false;

    final deleted = await ref
        .read(journalControllerProvider.notifier)
        .deleteEntry(entry.id);

    if (!mounted) return false;

    if (!deleted) {
      Navigator.of(context).pop();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not delete this entry. Please try again'),
        ),
      );
    }
    return deleted;
  }

  @override
  Widget build(BuildContext context) {
    final entriesAsync = ref.watch(journalEntriesProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppInsets.screenHorizontal,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.standard),
              JournalHeader(onAdd: _openEditor),
              const SizedBox(height: AppSpacing.standard),
              Text(
                'Your thoughts, always within reach.',
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.group),
              JournalSearchField(
                controller: _searchController,
                onChanged: (value) =>
                    setState(() => _filter = _filter.withQuery(value)),
              ),
              const SizedBox(height: AppSpacing.standard),
              JournalTypeFilters(
                selectedType: _filter.type,
                onChanged: (type) => setState(() {
                  _filter = _filter.withType(type);
                  _showAll = false;
                }),
              ),
              const SizedBox(height: AppSpacing.group),
              Expanded(
                child: entriesAsync.when(
                  loading: () => const JournalLoadingView(),
                  error: (error, stackTrace) => JournalErrorView(
                    onRetry: () => ref.invalidate(journalEntriesProvider),
                  ),
                  data: (entries) {
                    final filtered = _filter.apply(entries);

                    if (filtered.isEmpty) {
                      return JournalEmptyView(
                        hasSearch: _filter.isActive,
                        onCreate: _openEditor,
                      );
                    }

                    return JournalEntryList(
                      entries: filtered,
                      isFiltered: _filter.isActive,
                      showAll: _showAll,
                      onToggleShowAll: () =>
                          setState(() => _showAll = !_showAll),
                      onOpenEntry: _openEntry,
                      onDeleteEntry: _deleteEntry,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
