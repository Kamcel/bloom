import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/blank_box.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CalmHistoryLoadingView extends StatelessWidget {
  const CalmHistoryLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Semantics(
      label: l10n.calmHistoryLoading,
      child: ExcludeSemantics(
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.only(top: AppSpacing.standard),
          children: [
            const BlankBox(width: 240, height: 14),
            const SizedBox(height: AppSpacing.group),
            for (var i = 0; i < 4; i++)
              const Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.standard),
                child: BlankBox(width: double.infinity, height: 76),
              ),
          ],
        ),
      ),
    );
  }
}
