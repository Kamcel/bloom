import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/screens/my_experience_screen.dart';
import 'package:bloom/features/support/features/shared_experience/presentation/widgets/experience_submitted_view.dart';
import 'package:bloom/features/support/features/shared_experience/route/experience_navigation.dart';
import 'package:flutter/material.dart';

/// Shown after a story is submitted for review.
class ExperienceSubmittedScreen extends StatelessWidget {
  const ExperienceSubmittedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        actions: [
          IconButton(
            tooltip: 'Close',
            onPressed: () => closeExperienceFlow(context),
            icon: const Icon(Icons.close_rounded),
          ),
        ],
        showBack: true,
        showSkip: false,
      ),
      body: SafeArea(
        child: ExperienceSubmittedView(
          onDone: () => closeExperienceFlow(context),
          onViewMyStories: () {
            // Keep the navigator: this screen is gone once the flow closes.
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
