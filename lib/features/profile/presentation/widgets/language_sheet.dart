import 'package:bloom/core/models/app_language.dart';
import 'package:bloom/core/providers/app_language_provider.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Lets her choose a language and saves it through
/// `AppLanguageController.setLanguage`.
Future<void> showLanguageSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    backgroundColor: context.colors.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(kPhrSheetRadius),
      ),
    ),
    builder: (_) => const _LanguageSheet(),
  );
}

class _LanguageSheet extends ConsumerWidget {
  const _LanguageSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected =
        ref.watch(appLanguageControllerProvider).value ?? AppLanguage.english;

    return Padding(
      padding: phrScreenInsets,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: AppSpacing.standard),
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: context.colors.textSecondary.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.group),
          Text('Language', style: context.text.titleLarge),
          SizedBox(height: AppSpacing.tight),
          Text(
            'Bloom is in English for now. French and Spanish are coming. '
            'Your choice is saved, ready for when they arrive.',
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          SizedBox(height: AppSpacing.standard),
          for (final language in AppLanguage.values)
            _LanguageRow(
              language: language,
              selected: language == selected,
              onTap: () async {
                final navigator = Navigator.of(context);
                try {
                  await ref
                      .read(appLanguageControllerProvider.notifier)
                      .setLanguage(language);
                  navigator.pop();
                } catch (error, stackTrace) {
                  if (kDebugMode) {
                    debugPrint(
                      '[Settings] language save failed: $error\n$stackTrace',
                    );
                  }
                  if (context.mounted) {
                    showPhrSnack(
                      context,
                      'Couldn’t save your language. Please try again.',
                    );
                  }
                }
              },
            ),
          SizedBox(height: AppSpacing.group),
        ],
      ),
    );
  }
}

class _LanguageRow extends StatelessWidget {
  const _LanguageRow({
    required this.language,
    required this.selected,
    required this.onTap,
  });

  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final primary = context.colors.primary;

    return Semantics(
      button: true,
      selected: selected,
      label: language.label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(kPhrControlRadius),
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: AppSpacing.standard,
            horizontal: AppSpacing.tight,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  language.label,
                  style: context.text.titleMedium?.copyWith(
                    color: selected ? primary : null,
                  ),
                ),
              ),
              if (selected)
                PhosphorIcon(PhosphorIconsFill.checkCircle, color: primary),
            ],
          ),
        ),
      ),
    );
  }
}
