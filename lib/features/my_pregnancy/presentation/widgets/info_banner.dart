import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class InfoBanner extends StatelessWidget {
  const InfoBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.standard,
        vertical: AppSpacing.tight,
      ),
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.primarySoft.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Text(
        message,
        style: context.text.bodySmall?.copyWith(
          color: context.colors.textPrimary,
        ),
      ),
    );
  }
}
