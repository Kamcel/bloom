
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:bloom/features/support/features/journals/presentation/provider/journal_provider.dart';
import 'package:bloom/features/support/features/journals/presentation/screens/journal_entry_screens.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class JournalScreen extends ConsumerStatefulWidget {
  const JournalScreen({super.key});

  @override
  ConsumerState<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends ConsumerState<JournalScreen> {
  final _searchController = TextEditingController();

  String _query = '';
  JournalEntryType? _selectedType;
  bool _showAll = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openEditor() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const JournalEntryFormScreen(),
      ),
    );
  }

  void _openEntry(JournalEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => JournalEntryDetailScreen(entry: entry),
      ),
    );
  }

  List<JournalEntry> _filterEntries(List<JournalEntry> entries) {
    final query = _query.trim().toLowerCase();

    return entries.where((entry) {
      final matchesType =
          _selectedType == null || entry.entryType == _selectedType;

      final matchesSearch = query.isEmpty ||
          (entry.title?.toLowerCase().contains(query) ?? false) ||
          entry.body.toLowerCase().contains(query);

      return matchesType && matchesSearch;
    }).toList();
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
                onChanged: (value) => setState(() => _query = value),
              ),
              const SizedBox(height: AppSpacing.standard),
              JournalTypeFilters(
                selectedType: _selectedType,
                onChanged: (value) => setState(() {
                  _selectedType = value;
                  _showAll = false;
                }),
              ),
              const SizedBox(height: AppSpacing.group),
              Expanded(
                child: entriesAsync.when(
                  loading: () => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  error: (error, stackTrace) => Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.group),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.error_outline_rounded, size: 40),
                          const SizedBox(height: AppSpacing.standard),
                          Text(
                            'We couldn’t load your journal.',
                            style: context.text.titleMedium,
                          ),
                          TextButton(
                            onPressed: () => ref.invalidate(
                              journalEntriesProvider,
                            ),
                            child: const Text('Try again'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  data: (entries) {
                    final filtered = _filterEntries(entries);
                    final visible = _showAll
                        ? filtered
                        : filtered.take(3).toList();

                    if (filtered.isEmpty) {
                      return JournalEmptyView(
                        hasSearch: _query.isNotEmpty ||
                            _selectedType != null,
                        onCreate: _openEditor,
                      );
                    }

                    return ListView(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.breathing,
                      ),
                      children: [
                        JournalSectionHeading(
                          title: _query.isNotEmpty ||
                                  _selectedType != null
                              ? 'Search results'
                              : 'Recent entries',
                          actionLabel: filtered.length > 3
                              ? _showAll ? 'Show less' : 'View all'
                              : null,
                          onAction: () => setState(
                            () => _showAll = !_showAll,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.standard),
                        ...visible.map(
                          (entry) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.standard,
                            ),
                            child: JournalEntryCard(
                              entry: entry,
                              onTap: () => _openEntry(entry),
                            ),
                          ),
                        ),
                      ],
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
