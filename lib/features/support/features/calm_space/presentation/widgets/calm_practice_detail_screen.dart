import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/presentation/screens/calm_session_screen.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_navigation.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_practice_header.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_safety_notes_card.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_step_overview.dart';

import 'package:flutter/material.dart';

/// Read about a practice, including its safety notes, before starting it.
class CalmPracticeDetailScreen extends StatelessWidget {
  const CalmPracticeDetailScreen({super.key, required this.practice});

  final CalmPractice practice;

  @override
  Widget build(BuildContext context) {
    final steps = [...practice.steps]
      ..sort((a, b) => a.stepNumber.compareTo(b.stepNumber));

    return Scaffold(
      appBar: AppBar(title: const Text('Calm space')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppInsets.screenHorizontal,
            AppSpacing.standard,
            AppInsets.screenHorizontal,
            AppSpacing.breathing,
          ),
          children: [
            CalmPracticeHeader(practice: practice),
            const SizedBox(height: AppSpacing.group),
            CalmSafetyNotesCard(notes: practice.safetyNotes),
            const SizedBox(height: AppSpacing.group),
            CalmStepOverview(steps: steps),
            const SizedBox(height: AppSpacing.group),
            FilledButton(
              onPressed: steps.isEmpty
                  ? null
                  : () => Navigator.of(context).push(
                      calmFlowRoute(CalmSessionScreen(practice: practice)),
                    ),
              child: const Text('Begin'),
            ),
            const SizedBox(height: AppSpacing.tight),
            Text(
              'You can stop at any time. There’s no timer and nothing to get right.',
              textAlign: TextAlign.center,
              style: context.text.bodySmall?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
