import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ExperienceErrorView extends StatelessWidget {
  const ExperienceErrorView({super.key, required this.onRetry, this.message});

  final VoidCallback onRetry;
  final String? message;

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
              fit: BoxFit.cover,
              height: 300,
              width: 150,
            ),
            const SizedBox(height: AppSpacing.standard),
            Text(
              message ?? l10n.experienceFeedError,
              textAlign: TextAlign.center,
              style: context.text.titleMedium,
            ),
            TextButton(
              onPressed: onRetry,
              child: Text(l10n.experienceFeedRetry),
            ),
          ],
        ),
      ),
    );
  }
}
