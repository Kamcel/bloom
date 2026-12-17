import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/main_screen_app_bar.dart';
import 'package:bloom/features/support/features/calm_space/presentation/screens/calm_space_screen.dart';
import 'package:bloom/features/support/features/journals/presentation/screens/journal_screen.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/screens/mood_check_in_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/shared_experiences_screen.dart';
import 'package:bloom/features/support/screens/pregnancy_support_assessment_screen.dart';
import 'package:bloom/features/support/widgets/support_assessment_card.dart';
import 'package:bloom/features/support/widgets/support_destination.dart';
import 'package:bloom/features/support/widgets/support_feature_card.dart';
import 'package:bloom/features/support/widgets/support_feature_grid.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key, this.onOpenAssessment});

  final VoidCallback? onOpenAssessment;

  void _push(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  void _openAssessment(BuildContext context) {
    final override = onOpenAssessment;
    if (override != null) {
      override();
      return;
    }

    _push(context, const PregnancySupportAssessmentScreen());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: MainScreenAppBar(
        title: l10n.navSupport,
        subTitle: l10n.supportTagline,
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
            SupportAssessmentCard(
              onTap: () => _openAssessment(context),
              imageUrl: 'assets/images/assessment.webp',
            ),
            const SizedBox(height: AppSpacing.group),
            Text(l10n.supportMoreWays, style: context.text.headlineMedium),
            const SizedBox(height: AppSpacing.standard),
            SupportFeatureGrid(
              children: [
                SupportFeatureCard(
                  bgColor: AppColor.softPurple,
                  destination: SupportDestination.journal,
                  onTap: () => _push(context, const JournalScreen()),
                ),
                SupportFeatureCard(
                  bgColor: AppColor.paleLilac,
                  destination: SupportDestination.calmSpace,
                  onTap: () => _push(context, const CalmSpaceScreen()),
                ),
                SupportFeatureCard(
                  bgColor: AppColor.pastelPink,
                  destination: SupportDestination.moodTracker,
                  onTap: () => _push(
                    context,
                    MoodCheckInScreen(
                      onExploreSupport: () => _openAssessment(context),
                    ),
                  ),
                ),
                SupportFeatureCard(
                  bgColor: AppColor.mintGreen,
                  destination: SupportDestination.sharedExperiences,
                  onTap: () => _push(context, const SharedExperiencesScreen()),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.group),
            Text(
              l10n.supportUrgentNote,
              style: context.text.bodySmall?.copyWith(
                color: context.colors.textSecondary,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
