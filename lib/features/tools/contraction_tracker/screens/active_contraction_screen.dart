import 'dart:async';

import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_session.dart';
import 'package:bloom/features/tools/contraction_tracker/data/repository/contraction_repository_impl.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/controllers/contraction_controller.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/provider/contraction_provider.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';
import 'package:bloom/features/tools/contraction_tracker/screens/contraction_session_screen.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_active_content.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_active_loading_view.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_builder.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_details_sheet.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_dialogs.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_error_view.dart';

import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_no_session_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The heart of the feature: one big button, one big timer.
///
/// The screen redraws every second, but every number is worked out from real
/// timestamps (start time vs now), never counted up, so it stays correct if the
/// phone locks or the app goes to the background.
class ActiveContractionScreen extends ConsumerStatefulWidget {
  const ActiveContractionScreen({super.key});

  @override
  ConsumerState<ActiveContractionScreen> createState() =>
      _ActiveContractionScreenState();
}

class _ActiveContractionScreenState
    extends ConsumerState<ActiveContractionScreen> {
  Timer? _ticker;
  bool _isBusy = false;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  ContractionController get _notifier =>
      ref.read(contractionControllerProvider.notifier);

  void _tell(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  /// Start a contraction, or stop the one that is running.
  Future<void> _toggle(ContractionSession session) async {
    if (_isBusy) return;
    setState(() => _isBusy = true);

    try {
      final running = session.contractions
          .where((c) => !c.isCompleted)
          .firstOrNull;

      if (running == null) {
        await _notifier.startContraction(newContraction(sessionId: session.id));
        if (mounted) setState(() => _isBusy = false);
      } else {
        final endedAt = DateTime.now();
        await _notifier.endContraction(
          sessionId: session.id,
          contractionId: running.id,
          endedAt: endedAt,
        );
        if (!mounted) return;
        setState(() => _isBusy = false);
        await _showJustRecorded(running.copyWith(endedAt: endedAt));
      }
    } catch (error) {
      if (!mounted) return;
      setState(() => _isBusy = false);
      _tell(contractionErrorMessage(error));
    }
  }

  /// Right after a stop. The contraction is already saved, so closing this
  /// sheet loses nothing. It adds intensity and a note, or undoes a mistake.
  Future<void> _showJustRecorded(Contraction recorded) {
    return showContractionDetailsSheet(
      context,
      contraction: recorded,
      title: context.contractionL10n.contractionRecorded,
      onSave: _notifier.updateContraction,
      onKeepTiming: () => _notifier.updateContraction(
        recorded.copyWith(endedAt: null, updatedAt: DateTime.now()),
      ),
    );
  }

  Future<void> _editContraction(Contraction contraction, int number) {
    return showContractionDetailsSheet(
      context,
      contraction: contraction,
      title: context.contractionL10n.contractionNumber(number),
      allowTimeEdit: true,
      onSave: _notifier.updateContraction,
      onDelete: () async {
        final deleted = await _notifier.deleteContraction(
          sessionId: contraction.sessionId,
          contractionId: contraction.id,
        );
        if (!deleted) {
          throw ContractionTrackerException(
            context.contractionL10n.contractionDeleteError,
          );
        }
      },
    );
  }

  Future<void> _endSession(ContractionSession session) async {
    if (!await confirmEndSession(context) || !mounted) return;

    setState(() => _isBusy = true);

    try {
      await _notifier.completeSession(
        sessionId: session.id,
        endedAt: DateTime.now(),
      );
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => ContractionSessionScreen(sessionId: session.id),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _isBusy = false);
      _tell(contractionErrorMessage(error));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.contractionL10n;
    final sessionAsync = ref.watch(activeContractionSessionProvider);

    // Keeps the auto-dispose controller alive across every await above.
    ref.watch(contractionControllerProvider);

    return Scaffold(
      appBar: CustomAppBar(
        title: l10n.contractionTimerTitle,
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: sessionAsync.when(
          loading: () => const ContractionActiveLoadingView(),
          error: (error, stackTrace) => ContractionErrorView(
            message: l10n.contractionLoadSessionError,
            onRetry: () => ref.invalidate(activeContractionSessionProvider),
          ),
          data: (session) {
            if (session == null) {
              return ContractionNoSessionView(
                message: l10n.contractionNoSessionInProgress,
                onBack: () => Navigator.of(context).pop(),
              );
            }

            return ContractionActiveContent(
              session: session,
              now: DateTime.now(),
              isBusy: _isBusy,
              onToggle: () => _toggle(session),
              onOpenContraction: _editContraction,
              onEndSession: () => _endSession(session),
            );
          },
        ),
      ),
    );
  }
}
