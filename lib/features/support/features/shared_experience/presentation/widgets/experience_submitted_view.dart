
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class ExperienceSubmittedView extends StatelessWidget {
  const ExperienceSubmittedView({
    super.key,
    required this.onViewMyStories,
    required this.onDone,
    this.isWaitingToSync = false,
  });

  final VoidCallback onViewMyStories;
  final VoidCallback onDone;
  final bool isWaitingToSync;

  @override
  Widget build(BuildContext context) {
    final title = isWaitingToSync
        ? 'Your story is saved'
        : 'Thank you for sharing';

    final message = isWaitingToSync
        ? 'Your story is saved on this device, but it hasn’t reached our review team yet. Bloom will try to send it again when it can connect. You can check its status in My stories.'
        : 'Your story has been received and is pending review. It will appear in Shared experiences once it has been approved. You can follow its progress in My stories.';

    return ListView(
      padding: const EdgeInsets.all(AppInsets.screenHorizontal),
      children: [
        const SizedBox(height: AppSpacing.breathing),
        Icon(
          isWaitingToSync
              ? Icons.cloud_upload_outlined
              : Icons.favorite_rounded,
          size: 64,
          color: context.colors.primary,
        ),
        const SizedBox(height: AppSpacing.group),
        Text(
          title,
          textAlign: TextAlign.center,
          style: context.text.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.tight),
        Text(
          message,
          textAlign: TextAlign.center,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
            height: 1.5,
          ),
        ),
        const SizedBox(height: AppSpacing.group),
        Container(
          padding: const EdgeInsets.all(AppSpacing.standard),
          decoration: BoxDecoration(
            color: context.colors.primarySoft.withValues(alpha: 0.3),
            borderRadius: AppRadius.cardAll,
          ),
          child: Text(
            'Every question and shared experience helps Bloom build a more helpful knowledge bank for women navigating pregnancy.',
            textAlign: TextAlign.center,
            style: context.text.bodySmall?.copyWith(height: 1.5),
          ),
        ),
        const SizedBox(height: AppSpacing.breathing),
        FilledButton(
          onPressed: onViewMyStories,
          child: const Text('View my stories'),
        ),
        const SizedBox(height: AppSpacing.tight),
        OutlinedButton(
          onPressed: onDone,
          child: const Text('Back to Shared experiences'),
        ),
      ],
    );
  }
}
