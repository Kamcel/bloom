import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/shared_experience.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/share_experience_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_attribution_badge.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_category_pill.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_disclaimer_note.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_tag_chips.dart';
import 'package:bloom/features/support/features/shared_experience/utils/experience_formatters.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final SharedExperience experience;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CustomAppBar(
        title: l10n.experienceFeedDetailTitle,
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppInsets.screenHorizontal,
            AppSpacing.standard,
            AppInsets.screenHorizontal,
            AppSpacing.breathing,
          ),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: ExperienceCategoryPill(category: experience.category),
            ),
            const SizedBox(height: AppSpacing.standard),
            Text(experience.title, style: context.text.headlineMedium),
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
                  formatExperienceDate(experience.publishedAt),
                  style: context.text.labelSmall,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.group),
            Text(
              experience.story,
              style: context.text.bodyLarge?.copyWith(height: 1.8),
            ),
            if (experience.tags.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.group),
              ExperienceTagChips(tags: experience.tags),
            ],
            const SizedBox(height: AppSpacing.group),
            const ExperienceDisclaimerNote(),
            const SizedBox(height: AppSpacing.group),
            OutlinedButton(
              onPressed: () => ShareExperienceScreen.open(context),
              child: Text(l10n.experienceFeedShareOwn),
            ),
          ],
        ),
      ),
    );
  }
}
