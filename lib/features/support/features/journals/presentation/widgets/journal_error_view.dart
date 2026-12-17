import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class JournalErrorView extends StatelessWidget {
  const JournalErrorView({super.key, required this.onRetry});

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
            Image.asset(
              'assets/images/state_images/bloom_error.webp',
              fit: BoxFit.contain,
              height: 200,
              width: 400,
            ),
            const SizedBox(height: AppSpacing.standard),
            Text(
              l10n.journalLoadError,
              style: context.text.titleMedium,
              textAlign: TextAlign.center,
            ),
            TextButton(onPressed: onRetry, child: Text(l10n.commonRetry)),
          ],
        ),
      ),
    );
  }
}
