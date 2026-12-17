import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/blank_box.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class MoodHistoryLoadingView extends StatelessWidget {
  const MoodHistoryLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: AppSpacing.standard);
    final l10n = AppLocalizations.of(context)!;

    return Semantics(
      label: l10n.moodHistoryLoading,
      child: ExcludeSemantics(
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.only(
            top: AppSpacing.standard,
            bottom: AppSpacing.breathing,
          ),
          children: [
            const BlankBox(width: double.infinity, height: 44),
            gap,
            const BlankBox(width: double.infinity, height: 56),
            const SizedBox(height: AppSpacing.group),
            const BlankBox(width: double.infinity, height: 230),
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
            const BlankBox(width: double.infinity, height: 260),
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
