import 'dart:async';

import 'package:bloom/core/errors/bloom_error_message.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/tools/baby_movement_tracker/data/models/baby_movement.dart';
import 'package:bloom/features/tools/baby_movement_tracker/data/models/movement_session.dart';
import 'package:bloom/features/tools/baby_movement_tracker/data/models/movement_session_status.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/controllers/baby_movement_controller.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/provider/baby_movement_provider.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/utils/movement_format.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/history_nav_card.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/movement_ring_button.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/session_stats_card.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/urgent_guidance_notice.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

class MovementHomeScreen extends ConsumerStatefulWidget {
  const MovementHomeScreen({super.key, this.onOpenHistory});

  final VoidCallback? onOpenHistory;

  @override
  ConsumerState<MovementHomeScreen> createState() => _MovementHomeScreenState();
}

class _MovementHomeScreenState extends ConsumerState<MovementHomeScreen> {
  static const _uuid = Uuid();
  Timer? _ticker;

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

  Future<void> _startSession() async {
    final now = DateTime.now();
    final session = MovementSession(
      id: _uuid.v4(),
      startedAt: now,
      status: MovementSessionStatus.active,
      createdAt: now,
      updatedAt: now,
    );

    await _run(
      () => ref
          .read(babyMovementControllerProvider.notifier)
          .startSession(session),
    );
  }

  Future<void> _recordMovement(String sessionId) async {
    final now = DateTime.now();
    final movement = BabyMovement(
      id: _uuid.v4(),
      sessionId: sessionId,
      recordedAt: now,
      createdAt: now,
      updatedAt: now,
    );

    await _run(
      () => ref
          .read(babyMovementControllerProvider.notifier)
          .recordMovement(movement),
    );
  }

  Future<void> _endSession(String sessionId) async {
    await _run(
      () => ref
          .read(babyMovementControllerProvider.notifier)
          .endSession(sessionId: sessionId, endedAt: DateTime.now()),
    );
  }

  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
    } catch (error, stackTrace) {
      BloomErrorMessage.log(error, stackTrace, context: 'Baby movement action');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            BloomErrorMessage.from(
              error,
              fallback: BloomErrorMessage.saveFailed,
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final activeAsync = ref.watch(activeBabyMovementSessionProvider);
    final historyAsync = ref.watch(babyMovementSessionHistoryProvider);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: CustomAppBar(
        title: activeAsync.value == null
            ? l10n.movementTitle
            : l10n.movementSessionInProgress,
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: activeAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => AppErrorView(
            message: BloomErrorMessage.from(error),
            onRetry: () => ref.invalidate(activeBabyMovementSessionProvider),
          ),
          data: (active) {
            final last = historyAsync.value?.isNotEmpty == true
                ? historyAsync.value!.first
                : null;

            final shown = active ?? last;

            final lastMovement = shown == null || shown.movements.isEmpty
                ? null
                : (List.of(shown.movements)
                        ..sort((a, b) => a.recordedAt.compareTo(b.recordedAt)))
                      .last
                      .recordedAt;

            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppInsets.screenHorizontal,
              ),
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.standard),
                  Expanded(
                    child: Center(
                      child: MovementRingButton(
                        onTap: active == null
                            ? _startSession
                            : () => _recordMovement(active.id),
                      ),
                    ),
                  ),
                  SessionStatsCard(
                    session: shown == null
                        ? null
                        : MovementFormat.duration(
                            shown.duration ??
                                DateTime.now().difference(shown.startedAt),
                            l10n,
                          ),
                    period: shown == null
                        ? null
                        : MovementFormat.clock(shown.startedAt),
                    last: lastMovement == null
                        ? null
                        : MovementFormat.clock(lastMovement),
                    count: shown?.movementCount ?? 0,
                  ),
                  const SizedBox(height: AppSpacing.min),
                  if (active != null)
                    TextButton(
                      onPressed: () => _endSession(active.id),
                      child: Text(
                        l10n.movementEndSession,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    )
                  else ...[
                    HistoryNavCard(onTap: widget.onOpenHistory),
                    const SizedBox(height: AppSpacing.min),
                    const UrgentGuidanceNotice(),
                  ],
                  const SizedBox(height: AppSpacing.standard),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
