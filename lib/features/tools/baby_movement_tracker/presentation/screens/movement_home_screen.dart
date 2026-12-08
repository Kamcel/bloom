import 'package:bloom/core/theme/app_dimension.dart';

import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/history_nav_card.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/movement_ring_button.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/session_stats_card.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/urgent_guidance_notice.dart';
import 'package:flutter/material.dart';

/// Tracker home. Shows the start button, recent summary and history entry.
/// Standalone: all data comes in through the constructor.
class MovementHomeScreen extends StatelessWidget {
  final String? lastSession;
  final String? lastPeriod;
  final String? lastTime;
  final int lastCount;
  final VoidCallback? onStartSession;
  final VoidCallback? onOpenHistory;
  final VoidCallback? onOpenSettings;

  const MovementHomeScreen({
    super.key,
    this.lastSession,
    this.lastPeriod,
    this.lastTime,
    this.lastCount = 0,
    this.onStartSession,
    this.onOpenHistory,
    this.onOpenSettings,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Baby Movement',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: [
          IconButton(
            onPressed: onOpenSettings,
            icon: Icon(Icons.settings_outlined, color: colors.primary),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppInsets.screenHorizontal,
          ),
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.standard),
              Expanded(
                child: Center(child: MovementRingButton(onTap: onStartSession)),
              ),
              SessionStatsCard(
                session: lastSession,
                period: lastPeriod,
                last: lastTime,
                count: lastCount,
              ),
              const SizedBox(height: AppSpacing.min),
              HistoryNavCard(onTap: onOpenHistory),
              const SizedBox(height: AppSpacing.min),
              const UrgentGuidanceNotice(),
              const SizedBox(height: AppSpacing.standard),
            ],
          ),
        ),
      ),
    );
  }
}
