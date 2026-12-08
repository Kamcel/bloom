import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';

/// One data row inside a history day group.
class SessionHistoryRow {
  final String timeRange; // e.g. "18:12 - 20:12"
  final String duration; // e.g. "2h 0m"
  final int movementCount;

  const SessionHistoryRow({
    required this.timeRange,
    required this.duration,
    required this.movementCount,
  });
}

/// Card grouping a day's sessions under a date header.
/// Standalone: pass [dateLabel], [rows], and [onRowTap].
class SessionHistoryGroup extends StatelessWidget {
  final String dateLabel; // e.g. "Dec 7"
  final List<SessionHistoryRow> rows;
  final ValueChanged<int>? onRowTap;

  const SessionHistoryGroup({
    super.key,
    required this.dateLabel,
    required this.rows,
    this.onRowTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final sessionWord = rows.length == 1 ? 'session' : 'sessions';

    return Container(
      padding: AppInsets.card,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.min),
            child: Row(
              children: [
                Container(
                  width: AppSize.buttonSmall,
                  height: AppSize.buttonSmall,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColor.pinkTint,
                  ),
                  child: const Icon(
                    Icons.calendar_today,
                    size: AppSize.iconSmall,
                    color: AppColor.primaryDeep,
                  ),
                ),
                const SizedBox(width: AppSpacing.min),
                Expanded(child: Text(dateLabel, style: textTheme.titleMedium)),
                Text(
                  '${rows.length} $sessionWord',
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColor.hairline),
          for (var i = 0; i < rows.length; i++)
            _SessionRowTile(
              row: rows[i],
              onTap: onRowTap == null ? null : () => onRowTap!(i),
            ),
        ],
      ),
    );
  }
}

class _SessionRowTile extends StatelessWidget {
  final SessionHistoryRow row;
  final VoidCallback? onTap;

  const _SessionRowTile({required this.row, this.onTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: AppSize.minTapTarget + AppSpacing.standard,
        child: Row(
          children: [
            Expanded(
              flex: 4,
              child: Text(row.timeRange, style: textTheme.titleSmall),
            ),
            Expanded(
              flex: 3,
              child: Text(
                row.duration,
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.min,
                vertical: AppSpacing.tight,
              ),
              decoration: BoxDecoration(
                color: AppColor.pinkTint,
                borderRadius: AppRadius.featureAll,
              ),
              child: Text(
                '${row.movementCount}',
                style: textTheme.labelLarge?.copyWith(
                  color: AppColor.primaryDeep,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.tight),
            Icon(
              Icons.expand_more,
              size: AppSize.iconMedium,
              color: colors.outline,
            ),
          ],
        ),
      ),
    );
  }
}
