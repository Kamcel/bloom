import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

/// No check-ins at all yet. Calm and pressure-free.
class MoodHistoryEmptyView extends StatelessWidget {
  const MoodHistoryEmptyView({super.key, required this.onCheckIn});

  final VoidCallback onCheckIn;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.group),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.spa_outlined, size: 48, color: context.colors.secondary),
            const SizedBox(height: AppSpacing.standard),
            Text('Nothing here yet', style: context.text.titleLarge),
            const SizedBox(height: AppSpacing.tight),
            Text(
              'Your check-ins will appear here. There’s no pressure, and you can start whenever you like.',
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
            const SizedBox(height: AppSpacing.standard),
            FilledButton(
              onPressed: onCheckIn,
              child: const Text('Check in now'),
            ),
          ],
        ),
      ),
    );
  }
}
