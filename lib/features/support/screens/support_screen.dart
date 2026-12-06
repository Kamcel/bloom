import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/presentation/screens/calm_space_screen.dart';
import 'package:bloom/features/support/features/journals/presentation/screens/journal_screen.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/screens/mood_check_in_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/shared_experiences_screen.dart';
import 'package:bloom/features/support/widgets/support_assessment_card.dart';
import 'package:bloom/features/support/widgets/support_destination.dart';
import 'package:bloom/features/support/widgets/support_feature_card.dart';
import 'package:bloom/features/support/widgets/support_feature_grid.dart';

import 'package:flutter/material.dart';

/// The Support hub: the assessment up top, then four doors in a 2 x 2 grid.
/// It holds no state. It only decides where each card goes.
class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key, this.onOpenAssessment});

  /// Opens the pregnancy assessment. The assessment screens aren't built yet,
  /// so until you pass this the card shows a gentle "coming soon" message.
  /// Once passed, the mood tracker's "Explore support" offer uses it too.
  final VoidCallback? onOpenAssessment;

  void _push(BuildContext context, Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  void _openAssessment(BuildContext context) {
    final open = onOpenAssessment;
    if (open != null) {
      open();
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('The pregnancy assessment is coming soon.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        // Two-line title needs more than the default 56 high toolbar.
        toolbarHeight: 80,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Support', style: context.text.headlineLarge),
            const SizedBox(height: AppSpacing.tight),
            Text(
              'A little more supported, every step of the way.',
              style: context.text.bodySmall,
            ),
          ],
        ),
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
            SupportAssessmentCard(onTap: () => _openAssessment(context)),
            const SizedBox(height: AppSpacing.group),
            Text('More ways to feel supported', style: context.text.titleLarge),
            const SizedBox(height: AppSpacing.standard),
            SupportFeatureGrid(
              children: [
                SupportFeatureCard(
                  destination: SupportDestination.journal,
                  onTap: () => _push(context, const JournalScreen()),
                ),
                SupportFeatureCard(
                  destination: SupportDestination.calmSpace,
                  onTap: () => _push(context, const CalmSpaceScreen()),
                ),
                SupportFeatureCard(
                  destination: SupportDestination.moodTracker,
                  onTap: () => _push(
                    context,
                    MoodCheckInScreen(
                      onExploreSupport: onOpenAssessment == null
                          ? null
                          : () => _openAssessment(context),
                    ),
                  ),
                ),
                SupportFeatureCard(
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
