import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/presentation/utils/calm_formatters.dart';
import 'package:bloom/features/support/features/calm_space/presentation/utils/calm_practice_presentation.dart';
import 'package:bloom/features/support/features/calm_space/presentation/widgets/calm_practice_image.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CalmCompleteView extends StatelessWidget {
  const CalmCompleteView({
    super.key,
    required this.practice,
    required this.duration,
    required this.onTryAnother,
    required this.onViewSessions,
  });

  final CalmPractice practice;
  final Duration duration;
  final VoidCallback onTryAnother;
  final VoidCallback onViewSessions;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ListView(
      padding: const EdgeInsets.all(AppInsets.screenHorizontal),
      children: [
        const SizedBox(height: AppSpacing.breathing),
        Center(
          child: CalmPracticeImage(
            practiceId: practice.id,
            size: 112,
            radius: 36,
          ),
        ),
        const SizedBox(height: AppSpacing.group),
        Text(
          l10n.calmCompleteTitle,
          textAlign: TextAlign.center,
          style: context.text.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.tight),
        Text(
          '${practice.id.localizedTitle(context)} · '
          '${formatSessionLength(context, duration)}',
          textAlign: TextAlign.center,
          style: context.text.bodyMedium?.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
        const SizedBox(height: AppSpacing.breathing),
        FilledButton(onPressed: onTryAnother, child: Text(l10n.calmTryAnother)),
        const SizedBox(height: AppSpacing.tight),
        OutlinedButton(
          onPressed: onViewSessions,
          child: Text(l10n.calmViewSessions),
        ),
      ],
    );
  }
}
