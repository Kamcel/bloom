import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction.dart';
import 'package:bloom/features/tools/contraction_tracker/data/repository/contraction_repository_impl.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/controllers/contraction_controller.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/provider/contraction_provider.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_active_loading_view.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_builder.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_details_sheet.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_dialogs.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_error_view.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_no_session_view.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_session_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One finished session: the summary shown right after you end a session, and
/// the details when you open it from history. Same screen, so no extra navigation.
class ContractionSessionScreen extends ConsumerStatefulWidget {
  const ContractionSessionScreen({super.key, required this.sessionId});

  final String sessionId;

  @override
  ConsumerState<ContractionSessionScreen> createState() =>
      _ContractionSessionScreenState();
}

class _ContractionSessionScreenState
    extends ConsumerState<ContractionSessionScreen> {
  ContractionController get _notifier =>
      ref.read(contractionControllerProvider.notifier);

  void _tell(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _editContraction(Contraction contraction, int number) {
    return showContractionDetailsSheet(
      context,
      contraction: contraction,
      title: 'Contraction $number',
      allowTimeEdit: true,
      onSave: _notifier.updateContraction,
      onDelete: () async {
        final deleted = await _notifier.deleteContraction(
          sessionId: contraction.sessionId,
          contractionId: contraction.id,
        );
        if (!deleted) {
          throw const ContractionTrackerException(
            'That contraction couldn’t be deleted.',
          );
        }
      },
    );
  }

  Future<void> _deleteSession() async {
    if (!await confirmDeleteSession(context) || !mounted) return;

    try {
      await _notifier.deleteSession(widget.sessionId);
      if (mounted) Navigator.of(context).pop();
    } catch (error) {
      if (mounted) _tell(contractionErrorMessage(error));
    }
  }

  @override
  Widget build(BuildContext context) {
    final sessionAsync = ref.watch(
      contractionSessionByIdProvider(widget.sessionId),
    );

    // Keeps the auto-dispose controller alive while it saves or deletes.
    ref.watch(contractionControllerProvider);

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Session summary',
        actions: [
          PopupMenuButton<_MenuAction>(
            tooltip: 'More',
            onSelected: (_) => _deleteSession(),
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: _MenuAction.delete,
                child: Text('Delete session'),
              ),
            ],
          ),
        ],
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: sessionAsync.when(
          loading: () => const ContractionActiveLoadingView(),
          error: (error, stackTrace) => ContractionErrorView(
            message: 'We couldn’t load this session.',
            onRetry: () => ref.invalidate(
              contractionSessionByIdProvider(widget.sessionId),
            ),
          ),
          data: (session) {
            if (session == null) {
              return ContractionNoSessionView(
                message: 'This session is no longer available.',
                onBack: () => Navigator.of(context).pop(),
              );
            }

            return ContractionSessionContent(
              session: session,
              onOpenContraction: _editContraction,
            );
          },
        ),
      ),
    );
  }
}

enum _MenuAction { delete }
