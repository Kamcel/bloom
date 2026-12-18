import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class UrgentGuidanceNotice extends StatelessWidget {
  final String? message;

  const UrgentGuidanceNotice({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: AppInsets.card,
      decoration: BoxDecoration(
        color: AppColor.urgentSurface,
        borderRadius: AppRadius.cardAll,
        border: Border.all(color: AppColor.urgent.withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.error_outline,
            color: AppColor.urgent,
            size: AppSize.iconMedium,
          ),
          const SizedBox(width: AppSpacing.min),
          Expanded(
            child: Text(
              message ?? l10n.movementUrgentGuidance,
              style: textTheme.bodySmall?.copyWith(
                color: AppColor.onUrgentTint,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
