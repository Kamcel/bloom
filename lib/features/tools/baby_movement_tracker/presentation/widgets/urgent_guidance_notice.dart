import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';

/// Clinical safety notice. Required on the tracker home and summary screens.
/// Wording comes from the Stage 1 spec, section 5. Do not shorten or soften it.
class UrgentGuidanceNotice extends StatelessWidget {
  final String message;

  const UrgentGuidanceNotice({
    super.key,
    this.message =
        'If your baby’s movements decrease, stop, become weaker or change '
        'from their usual pattern, contact your maternity team immediately. '
        'Do not wait until the following day.',
  });

  @override
  Widget build(BuildContext context) {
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
              message,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColor.onUrgentTint,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
