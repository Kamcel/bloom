import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class CalmHistoryEmptyView extends StatelessWidget {
  const CalmHistoryEmptyView({super.key, required this.onBrowse});

  final VoidCallback onBrowse;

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
            Text('No sessions yet', style: context.text.titleLarge),
            const SizedBox(height: AppSpacing.tight),
            Text(
              'Whenever you’re ready, Calm space is here. There’s no pressure.',
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
            const SizedBox(height: AppSpacing.standard),
            FilledButton(onPressed: onBrowse, child: const Text('See practices')),
          ],
        ),
      ),
    );
  }
}
