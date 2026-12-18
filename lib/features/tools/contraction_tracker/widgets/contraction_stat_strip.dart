import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_formatters.dart';

import 'package:flutter/material.dart';

class ContractionStatStrip extends StatelessWidget {
  const ContractionStatStrip({
    super.key,
    required this.count,
    required this.averageDuration,
    required this.averageInterval,
  });

  final int count;
  final Duration? averageDuration;
  final Duration? averageInterval;

  @override
  Widget build(BuildContext context) {
    final l10n = context.contractionL10n;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.standard,
        vertical: AppSpacing.standard,
      ),
      decoration: BoxDecoration(
        color: context.colors.primarySoft.withValues(alpha: 0.3),
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        children: [
          _Stat(value: '$count', label: l10n.contractionContractions),
          _Stat(
            value: formatStat(averageDuration),
            label: l10n.contractionAverageDuration,
          ),
          _Stat(
            value: formatStat(averageInterval),
            label: l10n.contractionAverageInterval,
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: context.text.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: context.text.labelSmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
