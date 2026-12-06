import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

/// Shown if the practice catalogue has no practices.
class CalmEmptyView extends StatelessWidget {
  const CalmEmptyView({super.key});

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
            Text('Practices are on their way', style: context.text.titleLarge),
            const SizedBox(height: AppSpacing.tight),
            Text(
              'Calm space is being prepared. Please check back soon.',
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
