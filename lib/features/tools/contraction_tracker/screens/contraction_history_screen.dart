import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_session.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/controllers/contraction_controller.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/provider/contraction_provider.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';
import 'package:bloom/features/tools/contraction_tracker/screens/contraction_session_screen.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_builder.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_dialogs.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_error_view.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_history_loading_view.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_session_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Every finished session, newest first. Private to this device.
class ContractionHistoryScreen extends ConsumerStatefulWidget {
  const ContractionHistoryScreen({super.key});

  @override
  ConsumerState<ContractionHistoryScreen> createState() =>
      _ContractionHistoryScreenState();
}

class _ContractionHistoryScreenState
    extends ConsumerState<ContractionHistoryScreen> {
  Future<void> _deleteSession(ContractionSession session) async {
    if (!await confirmDeleteSession(context) || !mounted) return;

    try {
      await ref
          .read(contractionControllerProvider.notifier)
          .deleteSession(session.id);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(contractionErrorMessage(error))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.contractionL10n;
    final historyAsync = ref.watch(contractionSessionHistoryProvider);

    // Keeps the auto-dispose controller alive while a delete is running.
    ref.watch(contractionControllerProvider);

    return Scaffold(
      appBar: CustomAppBar(
        title: l10n.contractionMySessions,
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppInsets.screenHorizontal,
          ),
          child: historyAsync.when(
            loading: () => const ContractionHistoryLoadingView(),
            error: (error, stackTrace) => ContractionErrorView(
              onRetry: () => ref.invalidate(contractionSessionHistoryProvider),
            ),
            data: (sessions) {
              if (sessions.isEmpty) {
                return AppEmptyView(
                  title: l10n.contractionNoSessionsTitle,
                  message: l10n.contractionNoSessionsMessage,
                );
              }

              return ListView(
                padding: const EdgeInsets.only(
                  top: AppSpacing.standard,
                  bottom: AppSpacing.breathing,
                ),
                children: [
                  for (final session in sessions)
                    Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.standard,
                      ),
                      child: ContractionSessionCard(
                        session: session,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                ContractionSessionScreen(sessionId: session.id),
                          ),
                        ),
                        onDelete: () => _deleteSession(session),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
