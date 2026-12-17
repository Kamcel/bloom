import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/widgets/blank_box.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ExperienceLoadingView extends StatelessWidget {
  const ExperienceLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Semantics(
      label: l10n.experienceFeedLoading,
      child: ExcludeSemantics(
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          children: [
            const BlankBox(width: double.infinity, height: 96),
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
