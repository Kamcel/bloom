import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';

/// Shown in history when a selected day has no sessions.
class MovementEmptyState extends StatelessWidget {
  final String message;

  const MovementEmptyState({
    super.key,
    this.message = 'No records for this day',
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.timer_off_outlined,
            size: AppSize.iconLarge * 2,
            color: colors.outlineVariant,
          ),
          const SizedBox(height: AppSpacing.min),
          Text(
            message,
            style: textTheme.bodyLarge?.copyWith(color: colors.outline),
          ),
        ],
      ),
    );
  }
}
