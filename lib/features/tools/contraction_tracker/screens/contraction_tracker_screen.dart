import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_session.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/controllers/contraction_controller.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/provider/contraction_provider.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';
import 'package:bloom/features/tools/contraction_tracker/screens/active_contraction_screen.dart';
import 'package:bloom/features/tools/contraction_tracker/screens/contraction_history_screen.dart';
import 'package:bloom/features/tools/contraction_tracker/screens/contraction_session_screen.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_builder.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_dialogs.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_error_view.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_home_content.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_home_loading_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The entry point: start tracking, continue an open session, or look back.
class ContractionTrackerScreen extends ConsumerStatefulWidget {
  const ContractionTrackerScreen({super.key});

  @override
  ConsumerState<ContractionTrackerScreen> createState() =>
      _ContractionTrackerScreenState();
}

class _ContractionTrackerScreenState
    extends ConsumerState<ContractionTrackerScreen> {
  bool _isStarting = false;

  void _push(Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  void _tell(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _start() async {
    setState(() => _isStarting = true);

    try {
      await ref
          .read(contractionControllerProvider.notifier)
          .startSession(newSession());
    } catch (error) {
      if (!mounted) return;
      setState(() => _isStarting = false);
      _tell(contractionErrorMessage(error));
      return;
    }

    if (!mounted) return;
    setState(() => _isStarting = false);
    _push(const ActiveContractionScreen());
  }

  Future<void> _deleteSession(ContractionSession session) async {
    if (!await confirmDeleteSession(context) || !mounted) return;

    try {
      await ref
          .read(contractionControllerProvider.notifier)
          .deleteSession(session.id);
    } catch (error) {
      if (mounted) _tell(contractionErrorMessage(error));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.contractionL10n;
    final activeAsync = ref.watch(activeContractionSessionProvider);
    final historyAsync = ref.watch(contractionSessionHistoryProvider);

    // Keeps the auto-dispose controller alive while it starts or deletes.
    ref.watch(contractionControllerProvider);

    final Widget body;
    if (activeAsync.hasError || historyAsync.hasError) {
      body = ContractionErrorView(
        onRetry: () {
          ref.invalidate(activeContractionSessionProvider);
          ref.invalidate(contractionSessionHistoryProvider);
        },
      );
    } else if (!activeAsync.hasValue || !historyAsync.hasValue) {
      body = const ContractionHomeLoadingView();
    } else {
      body = ContractionHomeContent(
        activeSession: activeAsync.value,
        history: historyAsync.requireValue,
        isStarting: _isStarting,
        onStart: _start,
        onContinue: () => _push(const ActiveContractionScreen()),
        onOpenSession: (session) =>
            _push(ContractionSessionScreen(sessionId: session.id)),
        onDeleteSession: _deleteSession,
        onOpenHistory: () => _push(const ContractionHistoryScreen()),
      );
    }

    return Scaffold(
      appBar: CustomAppBar(
        showBack: true,
        showSkip: false,
        title: l10n.contractionTrackerTitle,
        actions: [
          IconButton(
            tooltip: l10n.contractionAllSessions,
            onPressed: () => _push(const ContractionHistoryScreen()),
            icon: const Icon(Icons.history_rounded),
          ),
        ],
      ),
      body: SafeArea(child: body),
    );
  }
}
