import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/shared_experience.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_attribution_badge.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_category_pill.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_tag_chips.dart';
import 'package:bloom/features/support/features/shared_experience/utils/experience_formatters.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ExperienceCard extends StatelessWidget {
  const ExperienceCard({
    super.key,
    required this.experience,
    required this.onTap,
  });

  final SharedExperience experience;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Material(
      color: context.colors.card,
      borderRadius: AppRadius.cardAll,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.standard),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ExperienceCategoryPill(category: experience.category),
                  const Spacer(),
                  Text(
                    formatExperienceDate(experience.publishedAt),
                    style: context.text.labelSmall,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.standard),
              Text(
                experience.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleMedium,
              ),
              const SizedBox(height: AppSpacing.tight),
              Text(
                experience.story,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.textSecondary,
                  height: 1.5,
                ),
              ),
              if (experience.tags.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.standard),
                ExperienceTagChips(tags: experience.tags, max: 3),
              ],
              const SizedBox(height: AppSpacing.standard),
              Row(
                children: [
                  Expanded(
                    child: ExperienceAttributionBadge(
                      attribution: experience.attribution,
                      displayName: experience.displayName,
                    ),
                  ),
                  Text(
                    l10n.experienceFeedReadStory,
                    style: context.text.labelMedium?.copyWith(
                      color: context.colors.primary,
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: context.colors.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
