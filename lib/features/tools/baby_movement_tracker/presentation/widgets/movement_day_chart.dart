import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';

/// One day's total for the chart. [totalMinutes] is the session time for that day.
class MovementChartDay {
  final String weekday; // e.g. "Dec"
  final String dayNumber; // e.g. "7"
  final int totalMinutes;

  const MovementChartDay({
    required this.weekday,
    required this.dayNumber,
    required this.totalMinutes,
  });
}

/// Simple bar chart of daily session time with a selected-day underline.
/// Standalone: pass [days] and [selectedIndex]. Y axis is 0h to 2h.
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
                      Text('${maxHours.toInt()}h', style: textTheme.labelSmall),
                      Text(
                        '${(maxHours / 2).toStringAsFixed(0)}h',
                        style: textTheme.labelSmall,
                      ),
                      Text('0h', style: textTheme.labelSmall),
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
