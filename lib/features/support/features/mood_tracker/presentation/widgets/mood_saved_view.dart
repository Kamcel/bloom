import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_image.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class MoodSavedView extends StatelessWidget {
  const MoodSavedView({
    super.key,
    required this.mood,
    required this.showSupportOffer,
    required this.onExploreSupport,
    required this.onMaybeLater,
    required this.onBackToSupport,
    required this.onViewHistory,
  });

  final MoodType mood;
  final bool showSupportOffer;
  final VoidCallback onExploreSupport;
  final VoidCallback onMaybeLater;
  final VoidCallback onBackToSupport;
  final VoidCallback onViewHistory;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppInsets.screenHorizontal,
        AppSpacing.breathing,
        AppInsets.screenHorizontal,
        AppSpacing.breathing,
      ),
      children: [
        Center(child: MoodImage(mood: mood, size: 112)),
        const SizedBox(height: AppSpacing.group),
        Text(
          l10n.moodCheckInSavedTitle,
          textAlign: TextAlign.center,
          style: context.text.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.tight),
        Text(
          l10n.moodCheckInSavedMessage,
          textAlign: TextAlign.center,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        if (showSupportOffer) ...[
          const SizedBox(height: AppSpacing.group),
          _SupportOffer(
            onExplore: onExploreSupport,
            onMaybeLater: onMaybeLater,
          ),
        ],
        const SizedBox(height: AppSpacing.group),
        OutlinedButton(
          onPressed: onBackToSupport,
          child: Text(l10n.moodCheckInBackSupport),
        ),
        Center(
          child: TextButton(
            onPressed: onViewHistory,
            child: Text(l10n.moodCheckInViewHistory),
          ),
        ),
      ],
    );
  }
}

class _SupportOffer extends StatelessWidget {
  const _SupportOffer({required this.onExplore, required this.onMaybeLater});

  final VoidCallback onExplore;
  final VoidCallback onMaybeLater;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.moodCheckInSupportQuestion,
            style: context.text.titleMedium,
          ),
          const SizedBox(height: AppSpacing.standard),
          Wrap(
            spacing: AppSpacing.tight,
            runSpacing: AppSpacing.tight,
            children: [
              FilledButton(
                onPressed: onExplore,
                child: Text(l10n.moodCheckInExploreSupport),
              ),
              TextButton(
                onPressed: onMaybeLater,
                child: Text(l10n.moodCheckInMaybeLater),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
