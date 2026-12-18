import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class MovementEmptyState extends StatelessWidget {
  final String? message;

  const MovementEmptyState({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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
            message ?? l10n.movementNoRecords,
            style: textTheme.bodyLarge?.copyWith(color: colors.outline),
          ),
        ],
      ),
    );
  }
}
