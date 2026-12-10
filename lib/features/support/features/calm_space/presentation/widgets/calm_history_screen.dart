import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_session.dart';
import 'package:bloom/features/support/features/calm_space/presentation/controllers/calm_session_controller.dart';
import 'package:bloom/features/support/features/calm_space/presentation/provider/calm_space_provider.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_history_error_view.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_history_loading_view.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_session_list.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Private session history: what you did and when. No scores, no streaks.
class CalmHistoryScreen extends ConsumerStatefulWidget {
  const CalmHistoryScreen({super.key});

  @override
  ConsumerState<CalmHistoryScreen> createState() => _CalmHistoryScreenState();
}

class _CalmHistoryScreenState extends ConsumerState<CalmHistoryScreen> {
  Future<void> _confirmDelete(CalmSession session) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove this session?'),
        content: const Text('It will be removed from your history.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final deleted = await ref
        .read(calmSessionControllerProvider.notifier)
        .deleteSession(session.id);

    if (!deleted && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not remove that session.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final historyAsync = ref.watch(calmSessionHistoryProvider);
    final practices = ref.watch(calmPracticesProvider);

    // Keeps the auto-dispose controller alive while a delete is running.
    ref.watch(calmSessionControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My sessions')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppInsets.screenHorizontal,
          ),
          child: historyAsync.when(
            loading: () => const CalmHistoryLoadingView(),
            error: (error, stackTrace) => CalmHistoryErrorView(
              onRetry: () => ref.invalidate(calmSessionHistoryProvider),
            ),
            data: (sessions) {
              if (sessions.isEmpty) {
                return const AppEmptyView(
                  title: 'No Sessions Found',
                  message: 'Whenever you’re ready, Calm space is here. There’s no pressure.',
                );
              }

              return CalmSessionList(
                sessions: sessions,
                practicesById: {for (final p in practices) p.id: p},
                onDelete: _confirmDelete,
              );
            },
          ),
        ),
      ),
    );
  }
}
