import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/movement_ring_button.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/session_stats_card.dart';

import 'package:flutter/material.dart';

/// Active tracking: record movements, see count, duration and last time, then end.
/// Durations come from timestamps passed in, not a running timer (spec section 4).
class MovementActiveScreen extends StatelessWidget {
  final int count;
  final String duration; // e.g. "0h 12m"
  final String lastTime; // e.g. "18:42" or "--"
  final VoidCallback? onRecordMovement;
  final VoidCallback? onEndSession;

  const MovementActiveScreen({
    super.key,
    required this.count,
    required this.duration,
    required this.lastTime,
    this.onRecordMovement,
    this.onEndSession,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colors.surface,
      appBar: CustomAppBar(
        title: 'Session in progress',
        showBack: true,
        showSkip: false,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppInsets.screenHorizontal,
          ),
          child: Column(
            children: [
              SessionStatsCard(
                session: duration,
                period: duration,
                last: lastTime,
                count: count,
              ),
              Expanded(
                child: Center(
                  child: MovementRingButton(onTap: onRecordMovement),
                ),
              ),
              TextButton(
                onPressed: onEndSession,
                child: Text(
                  'End session',
                  style: textTheme.labelLarge?.copyWith(color: colors.primary),
                ),
              ),
              const SizedBox(height: AppSpacing.standard),
            ],
          ),
        ),
      ),
    );
  }
}
