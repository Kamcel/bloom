import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction.dart';
import 'package:bloom/features/tools/contraction_tracker/presentation/utils/contraction_l10n.dart';
import 'package:bloom/features/tools/contraction_tracker/widgets/contraction_formatters.dart';

import 'package:bloom/features/tools/contraction_tracker/widgets/intensity_bolts.dart';
import 'package:flutter/material.dart';

class ContractionTimeline extends StatelessWidget {
  const ContractionTimeline({
    super.key,
    required this.contractions,
    required this.onTap,
  });

  final List<Contraction> contractions;
  final void Function(Contraction contraction, int number) onTap;

  @override
  Widget build(BuildContext context) {
    final count = contractions.length;

    return Column(
      children: [
        for (var i = count - 1; i >= 0; i--)
          _TimelineRow(
            number: i + 1,
            contraction: contractions[i],
            interval: contractions[i].intervalFrom(
              i == 0 ? null : contractions[i - 1],
            ),
            isNewest: i == count - 1,
            isOldest: i == 0,
            onTap: () => onTap(contractions[i], i + 1),
          ),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.number,
    required this.contraction,
    required this.interval,
    required this.isNewest,
    required this.isOldest,
    required this.onTap,
  });

  final int number;
  final Contraction contraction;
  final Duration? interval;
  final bool isNewest;
  final bool isOldest;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.contractionL10n;
    final line = context.colors.primarySoft.withValues(alpha: 0.5);
    final duration = contraction.duration;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.tight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      formatTimeOfDay(contraction.startedAt),
                      style: context.text.labelSmall,
                    ),
                    Text(
                      duration == null ? '—' : formatClock(duration),
                      style: context.text.titleMedium?.copyWith(
                        color: context.colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: 64,
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      width: 4,
                      color: isNewest ? Colors.transparent : line,
                    ),
                  ),
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: context.colors.primary,
                    child: Text(
                      '$number',
                      style: context.text.labelMedium?.copyWith(
                        color: context.colors.onPrimary,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      width: 4,
                      color: isOldest ? Colors.transparent : line,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.tight),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      interval == null
                          ? l10n.contractionTimeFirst
                          : formatClock(interval!),
                      style: context.text.titleMedium,
                    ),
                    IntensityBolts(intensity: contraction.intensity),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
