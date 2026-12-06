import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/shared_experience.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_card.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_intro_card.dart';
import 'package:flutter/material.dart';

/// The success view. Receives stories that are already filtered.
class ExperienceList extends StatelessWidget {
  const ExperienceList({
    super.key,
    required this.experiences,
    required this.onOpen,
    required this.onRefresh,
  });

  final List<SharedExperience> experiences;
  final ValueChanged<SharedExperience> onOpen;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        // Room for the floating "Share your story" button.
        padding: const EdgeInsets.only(bottom: 96),
        children: [
          const ExperienceIntroCard(),
          const SizedBox(height: AppSpacing.standard),
          for (final experience in experiences)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.standard),
              child: ExperienceCard(
                experience: experience,
                onTap: () => onOpen(experience),
              ),
            ),
        ],
      ),
    );
  }
}
