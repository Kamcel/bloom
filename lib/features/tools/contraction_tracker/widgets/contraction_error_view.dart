import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';

import 'package:flutter/material.dart';

class ContractionErrorView extends StatelessWidget {
  const ContractionErrorView({super.key, required this.onRetry, this.message});

  final VoidCallback onRetry;
  final String? message;

  @override
  Widget build(BuildContext context) {
    final l10n = context.contractionL10n;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.group),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, size: 40),
            const SizedBox(height: AppSpacing.standard),
            Text(
              message ?? l10n.contractionLoadSessionsError,
              textAlign: TextAlign.center,
              style: context.text.titleMedium,
            ),
            TextButton(
              onPressed: onRetry,
              child: Text(l10n.contractionTryAgain),
            ),
          ],
        ),
      ),
    );
  }
}
