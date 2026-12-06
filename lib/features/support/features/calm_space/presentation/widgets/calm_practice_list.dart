import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/presentation/utils/calm_formatters.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_featured_card.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_history_link.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_practice_tile.dart';
import 'package:flutter/material.dart';

/// The landing page content: greeting, one featured practice, the rest, and
/// a link to your private history. Needs no mood or assessment first.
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
          calmGreeting(DateTime.now()),
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        const SizedBox(height: AppSpacing.tight),
        Text(
          'Take a moment for yourself.',
          style: context.text.headlineMedium,
        ),
        const SizedBox(height: AppSpacing.tight),
        Text(
          'You don’t have to figure everything out right now. Let’s take one gentle step at a time.',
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
          Text('More ways to settle', style: context.text.titleLarge),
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
          'These exercises are for relaxation. They are not a treatment for any condition. If you are worried about your health, please talk to your midwife or doctor.',
          style: context.text.bodySmall?.copyWith(
            color: context.colors.textSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
