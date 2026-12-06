import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class SubmissionsEmptyView extends StatelessWidget {
  const SubmissionsEmptyView({super.key, required this.onShare});

  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.group),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.edit_note_rounded,
              size: 48,
              color: context.colors.secondary,
            ),
            const SizedBox(height: AppSpacing.standard),
            Text('No stories yet', style: context.text.titleLarge),
            const SizedBox(height: AppSpacing.tight),
            Text(
              'Anything you write will show up here, along with where it is in review. There’s no pressure to share.',
              textAlign: TextAlign.center,
              style: context.text.bodySmall,
            ),
            const SizedBox(height: AppSpacing.standard),
            FilledButton(
              onPressed: onShare,
              child: const Text('Write a story'),
            ),
          ],
        ),
      ),
    );
  }
}
