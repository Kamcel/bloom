import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/movement_ring_button.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/session_stats_card.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class MovementActiveScreen extends StatelessWidget {
  final int count;
  final String duration;
  final String lastTime;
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
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar: CustomAppBar(
        title: l10n.movementSessionInProgress,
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
                  l10n.movementEndSession,
                  style: TextStyle(color: colors.primary),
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
