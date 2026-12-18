import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';

import 'package:flutter/material.dart';

class ContractionSafetyNote extends StatelessWidget {
  const ContractionSafetyNote({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.contractionL10n;

    final decoration = BoxDecoration(
      color: context.colors.primarySoft.withValues(alpha: 0.3),
      borderRadius: AppRadius.cardAll,
    );

    if (compact) {
      return Material(
        color: Colors.transparent,
        borderRadius: AppRadius.cardAll,
        child: InkWell(
          borderRadius: AppRadius.cardAll,
          onTap: () => _showFull(context),
          child: Ink(
            padding: const EdgeInsets.all(AppSpacing.standard),
            decoration: decoration,
            child: Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  size: 20,
                  color: context.colors.primary,
                ),
                const SizedBox(width: AppSpacing.tight),
                Expanded(
                  child: Text(
                    l10n.contractionSafetyCompact,
                    style: context.text.bodySmall?.copyWith(height: 1.4),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: decoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 20,
                color: context.colors.primary,
              ),
              const SizedBox(width: AppSpacing.tight),
              Expanded(
                child: Text(
                  l10n.contractionSafetyHeadline,
                  style: context.text.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(
            l10n.contractionSafetyPattern,
            style: context.text.bodySmall?.copyWith(height: 1.5),
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(
            l10n.contractionSafetyUrgent,
            style: context.text.bodySmall?.copyWith(height: 1.5),
          ),
        ],
      ),
    );
  }

  void _showFull(BuildContext context) {
    final l10n = context.contractionL10n;

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.contractionSafetyHeadline),
        content: Text(
          '${l10n.contractionSafetyPattern}\n\n'
          '${l10n.contractionSafetyUrgent}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.contractionGotIt),
          ),
        ],
      ),
    );
  }
}
