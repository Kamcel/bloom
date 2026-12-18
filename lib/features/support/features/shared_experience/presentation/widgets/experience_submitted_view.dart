import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/l10n/app_localizations.dart';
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
    final l10n = AppLocalizations.of(context)!;

    final title = isWaitingToSync
        ? l10n.experienceSubmittedSavedTitle
        : l10n.experienceSubmittedThankYouTitle;

    final message = isWaitingToSync
        ? l10n.experienceSubmittedWaitingMessage
        : l10n.experienceSubmittedMessage;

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
            l10n.experienceSubmittedEncouragement,
            textAlign: TextAlign.center,
            style: context.text.bodySmall?.copyWith(height: 1.5),
          ),
        ),
        const SizedBox(height: AppSpacing.breathing),
        FilledButton(
          onPressed: onViewMyStories,
          child: Text(l10n.experienceSubmittedViewStories),
        ),
        const SizedBox(height: AppSpacing.tight),
        OutlinedButton(
          onPressed: onDone,
          child: Text(l10n.experienceSubmittedBackToFeed),
        ),
      ],
    );
  }
}
