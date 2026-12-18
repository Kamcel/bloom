import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';

import 'package:flutter/material.dart';

class ContractionStartCard extends StatelessWidget {
  const ContractionStartCard({
    super.key,
    required this.onStart,
    required this.isBusy,
  });

  final VoidCallback onStart;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.contractionL10n;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.colors.primarySoft.withValues(alpha: 0.5),
            ),
            child: Icon(
              Icons.bolt_rounded,
              size: 36,
              color: context.colors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.standard),
          Text(l10n.contractionReadyTitle, style: context.text.titleLarge),
          const SizedBox(height: AppSpacing.tight),
          Text(
            l10n.contractionReadyMessage,
            textAlign: TextAlign.center,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.textSecondary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.standard),
          FilledButton(
            onPressed: isBusy ? null : onStart,
            child: isBusy
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.contractionStartTracking),
          ),
        ],
      ),
    );
  }
}
