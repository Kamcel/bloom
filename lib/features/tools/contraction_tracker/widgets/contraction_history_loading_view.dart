import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/blank_box.dart';

import 'package:flutter/material.dart';

/// Mirrors the history list with plain blank boxes (no shimmer).
class ContractionHistoryLoadingView extends StatelessWidget {
  const ContractionHistoryLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading your sessions',
      child: ExcludeSemantics(
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.only(top: AppSpacing.standard),
          children: [
            for (var i = 0; i < 4; i++)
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
