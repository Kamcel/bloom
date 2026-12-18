import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_formatters.dart';

import 'package:bloom/features/tools/contraction_tracker/widgets/intensity_bolts.dart';
import 'package:flutter/material.dart';

class ContractionListRow extends StatelessWidget {
  const ContractionListRow({
    super.key,
    required this.number,
    required this.contraction,
    required this.interval,
    required this.onTap,
  });

  final int number;
  final Contraction contraction;
  final Duration? interval;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.contractionL10n;
    final duration = contraction.duration;

    return Material(
      color: context.colors.card,
      borderRadius: AppRadius.cardAll,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.standard),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: context.colors.primarySoft.withValues(
                  alpha: 0.6,
                ),
                child: Text('$number', style: context.text.labelMedium),
              ),
              const SizedBox(width: AppSpacing.standard),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      duration == null
                          ? l10n.contractionInProgress
                          : '${l10n.contractionDuration}: '
                                '${formatClock(duration)}',
                      style: context.text.titleSmall,
                    ),
                    Text(
                      '${l10n.contractionInterval}: '
                      '${formatStat(interval)}',
                      style: context.text.bodySmall?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formatTimeOfDay(contraction.startedAt),
                    style: context.text.labelSmall,
                  ),
                  IntensityBolts(intensity: contraction.intensity),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
