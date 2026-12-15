import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/main_screen_app_bar.dart';

import 'package:bloom/features/support/features/calm_space/presentation/screens/calm_space_screen.dart';
import 'package:bloom/features/support/features/journals/data/models/journal_entry_type.dart';
import 'package:bloom/features/support/features/journals/presentation/screens/journal_screen.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/screens/mood_check_in_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/shared_experiences_screen.dart';
import 'package:bloom/features/support/screens/pregnancy_support_assessment_screen.dart';

import 'package:bloom/features/support/widgets/support_assessment_card.dart';
import 'package:bloom/features/support/widgets/support_destination.dart';
import 'package:bloom/features/support/widgets/support_feature_card.dart';
import 'package:bloom/features/support/widgets/support_feature_grid.dart';
import 'package:flutter/material.dart';

/// The Support hub: the assessment up top, then four doors in a 2 x 2 grid.
/// It holds no state. It only decides where each card goes.
class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key, this.onOpenAssessment});

  /// Optional override for where the assessment card goes. By default it opens
  /// the Journal on its Assessment section. Pass this later if the assessment
  /// gets its own flow.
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
    return Scaffold(
      appBar: MainScreenAppBar(
        title: 'Support',
        subTitle: 'A little more supported, every step of the way.',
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
            Text(
              'More ways to feel supported',
              style: context.text.headlineMedium,
            ),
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
              'If something feels urgent, please contact your maternity team or your local emergency services.',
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
