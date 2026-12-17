import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_session.dart';
import 'package:bloom/features/support/features/calm_space/presentation/controllers/calm_session_controller.dart';
import 'package:bloom/features/support/features/calm_space/presentation/provider/calm_space_provider.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_history_error_view.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_history_loading_view.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_session_list.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CalmHistoryScreen extends ConsumerStatefulWidget {
  const CalmHistoryScreen({super.key});

  @override
  ConsumerState<CalmHistoryScreen> createState() => _CalmHistoryScreenState();
}

class _CalmHistoryScreenState extends ConsumerState<CalmHistoryScreen> {
  Future<void> _confirmDelete(CalmSession session) async {
    final l10n = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.calmHistoryDeleteTitle),
        content: Text(l10n.calmHistoryDeleteMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.calmHistoryRemove),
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
        SnackBar(
          content: Text(AppLocalizations.of(context)!.calmHistoryDeleteError),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final historyAsync = ref.watch(calmSessionHistoryProvider);
    final practices = ref.watch(calmPracticesProvider);

    ref.watch(calmSessionControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.calmHistoryTitle)),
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
                return AppEmptyView(
                  title: l10n.calmHistoryEmptyTitle,
                  message: l10n.calmHistoryEmptyMessage,
                );
              }

              return CalmSessionList(
                sessions: sessions,
                practicesById: {
                  for (final practice in practices) practice.id: practice,
                },
                onDelete: _confirmDelete,
              );
            },
          ),
        ),
      ),
    );
  }
}
