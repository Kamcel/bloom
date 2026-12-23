import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_info_content.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Baby and body in one card. Each row shows its headline and opens on tap.
class WeekStoryCard extends StatelessWidget {
  const WeekStoryCard({super.key, required this.baby, required this.body});

  final PregnancyInfoContent baby;
  final PregnancyInfoContent body;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.standard),
      child: Material(
        color: context.colors.card,
        borderRadius: AppRadius.featureAll,
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            _StoryRow(label: l10n.pregnancyBabyThisWeek, content: baby),
            Divider(height: 1, color: context.colors.divider),
            _StoryRow(label: l10n.pregnancyBodyThisWeek, content: body),
          ],
        ),
      ),
    );
  }
}

class _StoryRow extends StatelessWidget {
  const _StoryRow({required this.label, required this.content});

  final String label;
  final PregnancyInfoContent content;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      shape: const Border(),
      collapsedShape: const Border(),
      tilePadding: const EdgeInsets.all(AppSpacing.standard),
      childrenPadding: const EdgeInsets.fromLTRB(
        AppSpacing.standard,
        0,
        AppSpacing.standard,
        AppSpacing.standard,
      ),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      title: Text(
        label,
        style: context.text.labelMedium?.copyWith(
          color: context.colors.primary,
        ),
      ),
      subtitle: Text(content.title, style: context.text.titleMedium),
      children: [
        Text(
          content.description,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
