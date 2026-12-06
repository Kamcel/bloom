import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

/// Reminds readers that a story is one woman's experience, not advice.
class ExperienceDisclaimerNote extends StatelessWidget {
  const ExperienceDisclaimerNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.primarySoft.withValues(alpha: 0.3),
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, size: 20, color: context.colors.primary),
          const SizedBox(width: AppSpacing.tight),
          Expanded(
            child: Text(
              'This is one woman’s personal experience, not medical advice. '
              'If something is worrying you, please talk to your midwife or doctor.',
              style: context.text.bodySmall?.copyWith(
                color: context.colors.textPrimary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
