import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_formatters.dart';

import 'package:flutter/material.dart';

/// The big number. Counts the current contraction while one is running,
/// otherwise the time since the last one started (the interval so far).
class ContractionTimerDisplay extends StatelessWidget {
  const ContractionTimerDisplay({
    super.key,
    required this.elapsed,
    required this.caption,
  });

  final Duration elapsed;
  final String caption;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          formatClock(elapsed),
          style: context.text.headlineLarge?.copyWith(
            fontSize: 64,
            fontWeight: FontWeight.w600,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: AppSpacing.tight),
        Text(
          caption,
          textAlign: TextAlign.center,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
