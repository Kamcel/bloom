import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class MovementChartDay {
  final String weekday;
  final String dayNumber;
  final int totalMinutes;

  const MovementChartDay({
    required this.weekday,
    required this.dayNumber,
    required this.totalMinutes,
  });
}

class MovementDayChart extends StatelessWidget {
  final List<MovementChartDay> days;
  final int selectedIndex;
  final ValueChanged<int>? onDaySelected;
  final double maxHours;

  const MovementDayChart({
    super.key,
    required this.days,
    required this.selectedIndex,
    this.onDaySelected,
    this.maxHours = 2,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final maxMinutes = maxHours * 60;

    return Container(
      height: 260,
      padding: AppInsets.card,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: AppSpacing.group,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${maxHours.toInt()}${l10n.movementHours}',
                        style: textTheme.labelSmall,
                      ),
                      Text(
                        '${(maxHours / 2).toStringAsFixed(0)}${l10n.movementHours}',
                        style: textTheme.labelSmall,
                      ),
                      Text(
                        '0${l10n.movementHours}',
                        style: textTheme.labelSmall,
                      ),
                    ],
                  ),
                ),
                for (var i = 0; i < days.length; i++)
                  Expanded(
                    child: _DayBar(
                      day: days[i],
                      fraction: (days[i].totalMinutes / maxMinutes).clamp(
                        0.0,
                        1.0,
                      ),
                      selected: i == selectedIndex,
                      onTap: onDaySelected == null
                          ? null
                          : () => onDaySelected!(i),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DayBar extends StatelessWidget {
  final MovementChartDay day;
  final double fraction;
  final bool selected;
  final VoidCallback? onTap;

  const _DayBar({
    required this.day,
    required this.fraction,
    required this.selected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final labelColor = selected ? colors.primary : colors.onSurface;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: FractionallySizedBox(
                heightFactor: fraction == 0 ? 0.02 : fraction,
                child: Container(
                  width: AppSize.progressBar * 2,
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(AppSize.progressBar),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(
            day.dayNumber,
            style: textTheme.labelMedium?.copyWith(color: labelColor),
          ),
          Text(
            day.weekday,
            style: textTheme.labelSmall?.copyWith(color: labelColor),
          ),
          const SizedBox(height: AppSpacing.tight),
          Container(
            height: AppSize.progressBar,
            width: double.infinity,
            color: selected ? colors.primary : Colors.transparent,
          ),
        ],
      ),
    );
  }
}
