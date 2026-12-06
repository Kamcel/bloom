import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/blank_box.dart';
import 'package:flutter/material.dart';

/// Mirrors SubmissionList with plain blank boxes (no shimmer).
class SubmissionsLoadingView extends StatelessWidget {
  const SubmissionsLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading your stories',
      child: ExcludeSemantics(
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.only(top: AppSpacing.standard),
          children: [
            const BlankBox(width: 260, height: 14),
            const SizedBox(height: AppSpacing.group),
            for (var i = 0; i < 3; i++)
              const Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.standard),
                child: BlankBox(width: double.infinity, height: 170),
              ),
          ],
        ),
      ),
    );
  }
}
