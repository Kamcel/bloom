import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class OnboardingAppbar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onBack;
  final int currentStep;
  final int totalSteps;

  const OnboardingAppbar({
    super.key,
    this.onBack,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.group,
          AppSpacing.tight,
          AppSpacing.group,
          AppSpacing.tight,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: onBack,
                  child: Text(
                    l10n.commonBack,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Text(
                  l10n.onboardingStep(currentStep, totalSteps),
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            Gap.vStandard,
            Row(
              children: List.generate(totalSteps, (index) {
                final isCompletedOrActive = index < currentStep;

                return Expanded(
                  child: Container(
                    height: 8,
                    margin: EdgeInsets.only(
                      right: index == totalSteps - 1 ? 0 : AppSpacing.tight,
                    ),
                    decoration: BoxDecoration(
                      color: isCompletedOrActive
                          ? colors.primary
                          : colors.primaryContainer,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(100);
}
