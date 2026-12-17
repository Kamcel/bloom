import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_featured_card.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_history_link.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_practice_tile.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CalmPracticeList extends StatelessWidget {
  const CalmPracticeList({
    super.key,
    required this.practices,
    required this.onOpenPractice,
    required this.onOpenHistory,
  });

  final List<CalmPractice> practices;
  final ValueChanged<CalmPractice> onOpenPractice;
  final VoidCallback onOpenHistory;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hour = TimeOfDay.now().hour;

    final greeting = hour < 12
        ? l10n.calmGreetingMorning
        : hour < 17
        ? l10n.calmGreetingAfternoon
        : l10n.calmGreetingEvening;

    if (practices.isEmpty) {
      return const SizedBox.shrink();
    }

    final featured = practices.first;
    final others = practices.skip(1).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppInsets.screenHorizontal,
        AppSpacing.standard,
        AppInsets.screenHorizontal,
        AppSpacing.breathing,
      ),
      children: [
        Text(
          greeting,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        const SizedBox(height: AppSpacing.tight),
        Text(l10n.calmTakeMomentTitle, style: context.text.headlineMedium),
        const SizedBox(height: AppSpacing.tight),
        Text(
          l10n.calmTakeMomentMessage,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
            height: 1.5,
          ),
        ),
        const SizedBox(height: AppSpacing.group),
        CalmFeaturedCard(
          practice: featured,
          onBegin: () => onOpenPractice(featured),
        ),
        if (others.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.group),
          Text(l10n.calmMoreWays, style: context.text.titleLarge),
          const SizedBox(height: AppSpacing.standard),
          for (final practice in others)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.standard),
              child: CalmPracticeTile(
                practice: practice,
                onTap: () => onOpenPractice(practice),
              ),
            ),
        ],
        const SizedBox(height: AppSpacing.tight),
        CalmHistoryLink(onTap: onOpenHistory),
        const SizedBox(height: AppSpacing.standard),
        Text(
          l10n.calmDisclaimer,
          style: context.text.bodySmall?.copyWith(
            color: context.colors.textSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
