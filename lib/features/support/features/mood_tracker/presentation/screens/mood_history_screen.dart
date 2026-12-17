import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_controller.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_provider.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_range.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_history_content.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_history_error_view.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_history_loading_view.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MoodHistoryScreen extends ConsumerStatefulWidget {
  const MoodHistoryScreen({super.key});

  @override
  ConsumerState<MoodHistoryScreen> createState() => _MoodHistoryScreenState();
}

class _MoodHistoryScreenState extends ConsumerState<MoodHistoryScreen> {
  MoodDateRange _range = MoodDateRange.current(MoodRangeKind.week);

  Future<void> _confirmDelete(MoodEntry entry) async {
    final l10n = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.moodHistoryDeleteTitle),
        content: Text(l10n.moodHistoryDeleteMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.moodHistoryCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.moodHistoryDelete),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      await ref.read(moodControllerProvider.notifier).deleteMood(entry.id);
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.moodHistoryDeleteError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final entriesAsync = ref.watch(moodEntriesProvider);

    // Keep the auto-dispose controller alive while a delete is running.
    ref.watch(moodControllerProvider);

    return Scaffold(
      appBar: CustomAppBar(
        title: l10n.moodHistoryTitle,
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppInsets.screenHorizontal,
          ),
          child: entriesAsync.when(
            loading: () => const MoodHistoryLoadingView(),
            error: (error, stackTrace) => MoodHistoryErrorView(
              onRetry: () => ref.invalidate(moodEntriesProvider),
            ),
            data: (entries) {
              if (entries.isEmpty) {
                return AppEmptyView(
                  title: l10n.moodHistoryEmptyTitle,
                  message: l10n.moodHistoryEmptyMessage,
                );
              }

              return MoodHistoryContent(
                entries: entries,
                range: _range,
                onKindChanged: (kind) {
                  setState(() {
                    _range = MoodDateRange.current(kind);
                  });
                },
                onPrevious: () {
                  setState(() => _range = _range.previous());
                },
                onNext: _range.canGoNext()
                    ? () => setState(() => _range = _range.next())
                    : null,
                onDelete: _confirmDelete,
              );
            },
          ),
        ),
      ),
    );
  }
}
