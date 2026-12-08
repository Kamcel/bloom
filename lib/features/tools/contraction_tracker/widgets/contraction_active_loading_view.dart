import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/blank_box.dart';

import 'package:flutter/material.dart';

/// Mirrors ContractionActiveContent with plain blank boxes (no shimmer).
class ContractionActiveLoadingView extends StatelessWidget {
  const ContractionActiveLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading your session',
      child: ExcludeSemantics(
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppInsets.screenHorizontal),
          children: const [
            SizedBox(height: AppSpacing.standard),
            Center(child: BlankBox(width: 140, height: 20)),
            SizedBox(height: AppSpacing.group),
            Center(child: BlankBox(width: 200, height: 64)),
            SizedBox(height: AppSpacing.group),
            Center(child: BlankBox(width: 168, height: 168, radius: 84)),
            SizedBox(height: AppSpacing.group),
            BlankBox(width: double.infinity, height: 88),
            SizedBox(height: AppSpacing.standard),
            BlankBox(width: double.infinity, height: 64),
          ],
        ),
      ),
    );
  }
}
