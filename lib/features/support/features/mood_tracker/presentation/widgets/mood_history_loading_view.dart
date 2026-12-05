import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/support/features/journals/presentation/widgets/blank_box.dart';

import 'package:flutter/material.dart';

/// Mirrors MoodHistoryContent with plain blank boxes (no shimmer).
class MoodHistoryLoadingView extends StatelessWidget {
  const MoodHistoryLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: AppSpacing.standard);

    return Semantics(
      label: 'Loading your mood history',
      child: ExcludeSemantics(
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.only(
            top: AppSpacing.standard,
            bottom: AppSpacing.breathing,
          ),
          children: [
            const BlankBox(width: double.infinity, height: 44), // week/month
            gap,
            const BlankBox(width: double.infinity, height: 56), // range
            const SizedBox(height: AppSpacing.group),
            const BlankBox(
              width: double.infinity,
              height: 230,
            ), // grid or calendar
            gap,
            const Row(
              children: [
                Expanded(child: BlankBox(height: 84)),
                SizedBox(width: AppSpacing.standard),
                Expanded(child: BlankBox(height: 84)),
              ],
            ),
            gap,
            const Row(
              children: [
                Expanded(child: BlankBox(height: 84)),
                SizedBox(width: AppSpacing.standard),
                Expanded(child: BlankBox(height: 84)),
              ],
            ),
            gap,
            const BlankBox(width: double.infinity, height: 260), // chart
            const SizedBox(height: AppSpacing.group),
            const BlankBox(width: 120, height: 24),
            gap,
            for (var i = 0; i < 3; i++) ...[
              const BlankBox(width: double.infinity, height: 84),
              gap,
            ],
          ],
        ),
      ),
    );
  }
}
