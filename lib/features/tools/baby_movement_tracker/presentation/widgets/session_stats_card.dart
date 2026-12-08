import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';

/// Four-column summary card for the home screen: session, period, last, count.
/// Pass null for any value to show the "--" placeholder.
class SessionStatsCard extends StatelessWidget {
  final String? session;
  final String? period;
  final String? last;
  final int count;

  const SessionStatsCard({
    super.key,
    this.session,
    this.period,
    this.last,
    this.count = 0,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    Widget cell(String label, String value, {Color? valueColor}) {
      return Expanded(
        child: Column(
          children: [
            Text(
              value,
              style: textTheme.headlineSmall?.copyWith(
                color: valueColor ?? colors.onSurface,
              ),
            ),
            const SizedBox(height: AppSpacing.tight),
            Text(label, style: textTheme.labelSmall),
          ],
        ),
      );
    }

    Widget divider() =>
        Container(width: 1, height: 40, color: AppColor.hairline);

    return Container(
      padding: AppInsets.card,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        children: [
          cell('SESSION', session ?? '--'),
          divider(),
          cell('PERIOD', period ?? '--'),
          divider(),
          cell('LAST', last ?? '--'),
          divider(),
          cell(
            'COUNT',
            '$count',
            valueColor: colors.primary,
          ),
        ],
      ),
    );
  }
}
