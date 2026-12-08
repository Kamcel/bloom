import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class ContractionStartCard extends StatelessWidget {
  const ContractionStartCard({super.key, required this.onStart, required this.isBusy});

  final VoidCallback onStart;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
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
            child: Icon(Icons.bolt_rounded, size: 36, color: context.colors.primary),
          ),
          const SizedBox(height: AppSpacing.standard),
          Text('Ready when you are', style: context.text.titleLarge),
          const SizedBox(height: AppSpacing.tight),
          Text(
            'Start tracking, then tap each time a contraction begins and ends. Everything is saved on this device, even offline.',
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
                : const Text('Start tracking'),
          ),
        ],
      ),
    );
  }
}
