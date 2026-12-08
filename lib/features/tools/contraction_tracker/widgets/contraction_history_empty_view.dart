import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class ContractionHistoryEmptyView extends StatelessWidget {
  const ContractionHistoryEmptyView({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.group),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.bolt_rounded, size: 48, color: context.colors.secondary),
            const SizedBox(height: AppSpacing.standard),
            Text('No sessions yet', style: context.text.titleLarge),
            const SizedBox(height: AppSpacing.tight),
            Text(
              'Finished sessions will appear here.',
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
            const SizedBox(height: AppSpacing.standard),
            FilledButton(onPressed: onBack, child: const Text('Back to the tracker')),
          ],
        ),
      ),
    );
  }
}
