import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/blank_box.dart';
import 'package:flutter/material.dart';

/// Mirrors ExperienceList with plain blank boxes (no shimmer).
class ExperienceLoadingView extends StatelessWidget {
  const ExperienceLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading shared experiences',
      child: ExcludeSemantics(
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          children: [
            const BlankBox(width: double.infinity, height: 96), // intro
            const SizedBox(height: AppSpacing.standard),
            for (var i = 0; i < 3; i++)
              const Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.standard),
                child: BlankBox(width: double.infinity, height: 200),
              ),
          ],
        ),
      ),
    );
  }
}
