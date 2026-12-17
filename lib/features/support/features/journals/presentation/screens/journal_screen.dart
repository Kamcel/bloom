import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:bloom/features/support/features/journals/presentation/controllers/journal_controller.dart';
import 'package:bloom/features/support/features/journals/presentation/provider/journal_provider.dart';
import 'package:bloom/features/support/features/journals/presentation/screens/journal_entry_detail_screen.dart';
import 'package:bloom/features/support/features/journals/presentation/screens/journal_entry_form_screen.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_entry_list.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_error_view.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_filter.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_loading_view.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_search_field.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/journal_type_filters.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class JournalScreen extends ConsumerStatefulWidget {
  const JournalScreen({super.key, this.initialType});

  final JournalEntryType? initialType;

  @override
  ConsumerState<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends ConsumerState<JournalScreen> {
  final _searchController = TextEditingController();

  late JournalFilter _filter = JournalFilter(type: widget.initialType);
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

  Future<bool> _confirmDelete(JournalEntry entry) async {
    final l10n = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.journalDeleteConfirmTitle),
        content: Text(l10n.journalDeleteConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.commonDelete),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return false;

    try {
      await ref.read(journalControllerProvider.notifier).deleteEntry(entry.id);
    } catch (_) {}

    if (ref.read(journalControllerProvider).hasError) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l10n.journalDeleteError)));
      }
      return false;
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final entriesAsync = ref.watch(journalEntriesProvider);

    return Scaffold(
      appBar: CustomAppBar(
        showBack: true,
        showSkip: false,
        title: l10n.journalTitle,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openEditor,
        child: PhosphorIcon(PhosphorIcons.plus),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppInsets.screenHorizontal,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.tight),
              Text(
                l10n.journalTagline,
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.group),
              JournalSearchField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() => _filter = _filter.withQuery(value));
                },
              ),
              const SizedBox(height: AppSpacing.standard),
              JournalTypeFilters(
                selectedType: _filter.type,
                onChanged: (type) {
                  setState(() {
                    _filter = _filter.withType(type);
                    _showAll = false;
                  });
                },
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
                      return AppEmptyView(
                        title: l10n.journalNoEntriesTitle,
                        message: l10n.journalNoEntriesMessage,
                      );
                    }

                    return JournalEntryList(
                      entries: filtered,
                      isFiltered: _filter.isActive,
                      showAll: _showAll,
                      onToggleShowAll: () {
                        setState(() => _showAll = !_showAll);
                      },
                      onOpenEntry: _openEntry,
                      onDeleteEntry: _confirmDelete,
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
