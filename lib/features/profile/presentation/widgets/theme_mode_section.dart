import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/theme/theme_provider.dart';
import 'package:bloom/core/theme/theme_state.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class ThemeModeSection extends ConsumerWidget {
  const ThemeModeSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final themeState = ref.watch(themeProvider);
    final currentMode = themeState.value?.mode ?? AppThemeMode.system;

    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppRadius.feature),
        border: Border.all(
          color: context.colors.textSecondary.withValues(alpha: 0.12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColor.deepLavender.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Center(
                  child: PhosphorIcon(
                    PhosphorIconsRegular.sunDim,
                    color: AppColor.deepLavender,
                    size: 22,
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.standard),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.settingsAppearance,
                      style: context.text.titleSmall,
                    ),
                    Text(
                      l10n.settingsAppearanceDescription,
                      style: context.text.bodySmall?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.standard),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<AppThemeMode>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(
                  value: AppThemeMode.light,
                  icon: const Icon(Icons.light_mode_outlined, size: 17),
                  label: Text(l10n.settingsLight),
                ),
                ButtonSegment(
                  value: AppThemeMode.dark,
                  icon: const Icon(Icons.dark_mode_outlined, size: 17),
                  label: Text(l10n.settingsDark),
                ),
                ButtonSegment(
                  value: AppThemeMode.system,
                  icon: const Icon(Icons.settings_suggest_outlined, size: 17),
                  label: Text(l10n.settingsSystem),
                ),
              ],
              selected: {currentMode},
              onSelectionChanged: (selection) {
                ref.read(themeProvider.notifier).setMode(selection.first);
              },
            ),
          ),
          if (themeState.isLoading)
            Padding(
              padding: EdgeInsets.only(top: AppSpacing.tight),
              child: Text(
                l10n.settingsAppearanceLoading,
                style: context.text.bodySmall?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ),
          if (themeState.hasError)
            Padding(
              padding: EdgeInsets.only(top: AppSpacing.tight),
              child: Text(
                l10n.settingsAppearanceError,
                style: context.text.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
