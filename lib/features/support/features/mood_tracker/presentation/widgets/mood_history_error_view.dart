import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class MoodHistoryErrorView extends StatelessWidget {
  const MoodHistoryErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.group),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, size: 40),
            const SizedBox(height: AppSpacing.standard),
            Text(
              l10n.moodHistoryLoadError,
              textAlign: TextAlign.center,
              style: context.text.titleMedium,
            ),
            TextButton(onPressed: onRetry, child: Text(l10n.moodHistoryRetry)),
          ],
        ),
      ),
    );
  }
}
