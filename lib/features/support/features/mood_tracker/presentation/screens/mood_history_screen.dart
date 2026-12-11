import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_controller.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_provider.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/screens/mood_check_in_screen.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_range.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_history_content.dart';

import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_history_error_view.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_history_loading_view.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Owns the chosen period and the delete flow, and picks which state to show.
class MoodHistoryScreen extends ConsumerStatefulWidget {
  const MoodHistoryScreen({super.key});

  @override
  ConsumerState<MoodHistoryScreen> createState() => _MoodHistoryScreenState();
}

class _MoodHistoryScreenState extends ConsumerState<MoodHistoryScreen> {
  MoodDateRange _range = MoodDateRange.current(MoodRangeKind.week);

  void _openCheckIn() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const MoodCheckInScreen()));
  }

  Future<void> _confirmDelete(MoodEntry entry) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete this check-in?'),
        content: const Text('It will be removed from your mood history.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      await ref.read(moodControllerProvider.notifier).deleteMood(entry.id);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not delete that check-in.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final entriesAsync = ref.watch(moodEntriesProvider);

    // Keeps the auto-dispose controller alive while a delete is running.
    ref.watch(moodControllerProvider);

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Mood history',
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
                return const AppEmptyView(
                  title: 'No Check-Ins Found',
                  message: 'Your check-ins will appear here. There’s no pressure, and you can start whenever you like.',
                );
              }

              return MoodHistoryContent(
                entries: entries,
                range: _range,
                onKindChanged: (kind) =>
                    setState(() => _range = MoodDateRange.current(kind)),
                onPrevious: () => setState(() => _range = _range.previous()),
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
