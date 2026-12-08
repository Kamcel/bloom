import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/blank_box.dart';

import 'package:flutter/material.dart';

/// Mirrors ContractionHomeContent with plain blank boxes (no shimmer).
class ContractionHomeLoadingView extends StatelessWidget {
  const ContractionHomeLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading contraction tracker',
      child: ExcludeSemantics(
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            AppInsets.screenHorizontal,
            AppSpacing.standard,
            AppInsets.screenHorizontal,
            AppSpacing.breathing,
          ),
          children: [
            const BlankBox(width: double.infinity, height: 150), // safety note
            const SizedBox(height: AppSpacing.group),
            const BlankBox(width: double.infinity, height: 250), // start card
            const SizedBox(height: AppSpacing.group),
            const BlankBox(width: 160, height: 24),
            const SizedBox(height: AppSpacing.standard),
            for (var i = 0; i < 2; i++)
              const Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.standard),
                child: BlankBox(width: double.infinity, height: 104),
              ),
          ],
        ),
      ),
    );
  }
}
