import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/blank_box.dart';
import 'package:flutter/material.dart';

/// Mirrors JournalEntryList with plain blank boxes (no shimmer).
class JournalLoadingView extends StatelessWidget {
  const JournalLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading your journal',
      child: ExcludeSemantics(
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.only(bottom: AppSpacing.breathing),
          children: [
            const BlankBox(width: 160, height: 24),
            const SizedBox(height: AppSpacing.standard),
            for (var i = 0; i < 3; i++)
              const Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.standard),
                child: BlankBox(width: double.infinity, height: 142),
              ),
          ],
        ),
      ),
    );
  }
}
