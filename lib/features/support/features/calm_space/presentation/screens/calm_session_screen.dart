import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_session.dart';
import 'package:bloom/features/support/features/calm_space/presentation/controllers/calm_session_controller.dart';
import 'package:bloom/features/support/features/calm_space/presentation/screens/calm_session_complete_screen.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/breathing_orb.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_navigation.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_session_controls.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_session_progress.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_step_card.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

/// One guided session, a step at a time. Quiet by design: no timers or scores.
/// Leaving asks first, and nothing is saved unless you reach "Finish".
class CalmSessionScreen extends ConsumerStatefulWidget {
  const CalmSessionScreen({super.key, required this.practice});

  final CalmPractice practice;

  @override
  ConsumerState<CalmSessionScreen> createState() => _CalmSessionScreenState();
}

class _CalmSessionScreenState extends ConsumerState<CalmSessionScreen> {
  late final List<CalmPracticeStep> _steps;
  final DateTime _startedAt = DateTime.now();

  int _index = 0;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _steps = [...widget.practice.steps]
      ..sort((a, b) => a.stepNumber.compareTo(b.stepNumber));
  }

  bool get _isLast => _index == _steps.length - 1;

  Future<void> _finish() async {
    setState(() => _saving = true);

    // The repository needs the end to be after the start.
    final now = DateTime.now();
    final completedAt = now.isAfter(_startedAt)
        ? now
        : _startedAt.add(const Duration(seconds: 1));

    await ref
        .read(calmSessionControllerProvider.notifier)
        .completeSession(
          CalmSession(
            id: const Uuid().v4(),
            practiceId: widget.practice.id,
            startedAt: _startedAt,
            completedAt: completedAt,
          ),
        );

    if (!mounted) return;

    // The controller keeps errors in its state rather than throwing.
    if (ref.read(calmSessionControllerProvider).hasError) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Your session couldn’t be saved to your history.'),
        ),
      );
    }

    Navigator.of(context).pushReplacement(
      calmFlowRoute(
        CalmSessionCompleteScreen(
          practice: widget.practice,
          duration: completedAt.difference(_startedAt),
        ),
      ),
    );
  }

  Future<void> _confirmExit() async {
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('End this session?'),
        content: const Text(
          'That’s okay. You can come back whenever you like.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Keep going'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('End session'),
          ),
        ],
      ),
    );

    if (leave == true && mounted) closeCalmFlow(context);
  }

  @override
  Widget build(BuildContext context) {
    // Keeps the auto-dispose controller alive while the session is saved.
    ref.watch(calmSessionControllerProvider);

    final step = _steps[_index];
    final isBreathing = widget.practice.id == CalmPracticeId.deepBellyBreathing;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _confirmExit();
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: IconButton(
            tooltip: 'End session',
            onPressed: _saving ? null : _confirmExit,
            icon: const Icon(Icons.close_rounded),
          ),
          title: Text(widget.practice.title),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppInsets.screenHorizontal,
            ),
            child: Column(
              children: [
                const SizedBox(height: AppSpacing.standard),
                CalmSessionProgress(currentIndex: _index, total: _steps.length),
                const SizedBox(height: AppSpacing.group),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        if (isBreathing) ...[
                          const BreathingOrb(),
                          const SizedBox(height: AppSpacing.group),
                        ],
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: CalmStepCard(
                            key: ValueKey(_index),
                            step: step,
                            position: _index + 1,
                            total: _steps.length,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.standard),
                Text(
                  'Take your time. There’s no rush.',
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.standard),
                CalmSessionControls(
                  isFirst: _index == 0,
                  isLast: _isLast,
                  isBusy: _saving,
                  onPrevious: () => setState(() => _index--),
                  onNext: _isLast ? _finish : () => setState(() => _index++),
                ),
                const SizedBox(height: AppSpacing.group),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
