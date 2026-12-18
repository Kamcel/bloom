import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class HistoryNavCard extends StatelessWidget {
  final VoidCallback? onTap;
  final String? title;

  const HistoryNavCard({super.key, this.onTap, this.title});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.surfaceContainerLowest,
      borderRadius: AppRadius.cardAll,
      child: InkWell(
        borderRadius: AppRadius.cardAll,
        onTap: onTap,
        child: Padding(
          padding: AppInsets.card,
          child: Row(
            children: [
              Container(
                width: AppSize.buttonLarge,
                height: AppSize.buttonLarge,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.pinkTint,
                ),
                child: const Icon(
                  Icons.history,
                  color: AppColor.primaryDeep,
                  size: AppSize.iconMedium,
                ),
              ),
              const SizedBox(width: AppSpacing.min),
              Expanded(
                child: Text(
                  title ?? l10n.movementHistory,
                  style: textTheme.titleMedium,
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: colors.outline,
                size: AppSize.iconMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
