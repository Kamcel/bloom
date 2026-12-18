import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/my_experience_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_submitted_view.dart';
import 'package:bloom/features/support/features/shared_experience/route/experience_navigation.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ExperienceSubmittedScreen extends StatelessWidget {
  const ExperienceSubmittedScreen({super.key, this.isWaitingToSync = false});

  final bool isWaitingToSync;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CustomAppBar(
        actions: [
          IconButton(
            tooltip: l10n.experienceSubmittedClose,
            onPressed: () => closeExperienceFlow(context),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: ExperienceSubmittedView(
          isWaitingToSync: isWaitingToSync,
          onDone: () => closeExperienceFlow(context),
          onViewMyStories: () {
            final navigator = Navigator.of(context);
            closeExperienceFlow(context);
            navigator.push(
              MaterialPageRoute(builder: (_) => const MyExperiencesScreen()),
            );
          },
        ),
      ),
    );
  }
}
