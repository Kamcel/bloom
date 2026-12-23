import 'package:bloom/core/errors/bloom_error_message.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/widgets/custom_app_bar.dart';
import 'package:bloom/core/widgets/states/app_empty_view.dart';
import 'package:bloom/core/widgets/states/app_error_view.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';
import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_item.dart';
import 'package:bloom/features/tools/preparation_checklist/presentation/provider/preparation_checklist_provider.dart';
import 'package:bloom/features/tools/preparation_checklist/presentation/widgets/checklist_category_card.dart';
import 'package:bloom/features/tools/preparation_checklist/presentation/widgets/checklist_progress_hero.dart';
import 'package:bloom/features/tools/preparation_checklist/presentation/widgets/preparation_checklist_progress.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class PreparationChecklistScreen extends ConsumerStatefulWidget {
  const PreparationChecklistScreen({super.key});

  @override
  ConsumerState<PreparationChecklistScreen> createState() =>
      _PreparationChecklistScreenState();
}

class _PreparationChecklistScreenState
    extends ConsumerState<PreparationChecklistScreen> {
  bool _onlyRemaining = false;

  Future<void> _toggle(PreparationChecklistItem item) async {
    HapticFeedback.selectionClick();

    try {
      await ref
          .read(preparationChecklistRepositoryProvider)
          .setItemCompleted(itemId: item.id, isCompleted: !item.isCompleted);
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[Checklist] toggle failed: $error\n$stackTrace');
      }

      if (mounted) {
        showPhrSnack(
          context,
          AppLocalizations.of(context)!.checklistToggleError,
        );
      }
    }
  }

  Future<void> _confirmReset() async {
    final l10n = AppLocalizations.of(context)!;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.checklistResetTitle),
        content: Text(l10n.checklistResetMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.checklistCancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: Text(l10n.checklistClearTicks),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await ref.read(preparationChecklistRepositoryProvider).resetProgress();
    } catch (error, stackTrace) {
      if (kDebugMode) {
        debugPrint('[Checklist] reset failed: $error\n$stackTrace');
      }

      if (mounted) {
        showPhrSnack(
          context,
          AppLocalizations.of(context)!.checklistResetError,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final items = ref.watch(preparationChecklistItemsProvider);
    final hasTicks = items.value?.any((item) => item.isCompleted) ?? false;

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: CustomAppBar(
        title: l10n.checklistScreenTitle,
        actions: [
          PopupMenuButton<void>(
            tooltip: l10n.checklistMoreOptions,
            color: context.colors.card,
            shape: RoundedRectangleBorder(borderRadius: AppRadius.cardAll),
            icon: PhosphorIcon(
              PhosphorIconsBold.dotsThree,
              color: context.colors.textPrimary,
            ),
            itemBuilder: (context) => [
              PopupMenuItem<void>(
                enabled: hasTicks,
                onTap: _confirmReset,
                child: Row(
                  children: [
                    PhosphorIcon(
                      PhosphorIconsRegular.arrowCounterClockwise,
                      size: 20,
                      color: context.colors.textPrimary,
                    ),
                    SizedBox(width: AppSpacing.tight),
                    Text(l10n.checklistStartOver),
                  ],
                ),
              ),
            ],
          ),
        ],
        showBack: true,
        showSkip: false,
      ),
      body: items.when(
        skipLoadingOnReload: true,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => AppErrorView(
          onRetry: () => ref.invalidate(preparationChecklistItemsProvider),
          message: BloomErrorMessage.from(error),
        ),
        data: (list) {
          if (list.isEmpty) {
            return AppEmptyView(
              title: l10n.checklistEmptyTitle,
              message: l10n.checklistEmptyMessage,
            );
          }

          return _content(context, list);
        },
      ),
    );
  }

  Widget _content(BuildContext context, List<PreparationChecklistItem> list) {
    final l10n = AppLocalizations.of(context)!;
    final overall = ChecklistProgress.of(list);
    final grouped = groupByCategory(list);

    final cards = <Widget>[];

    for (final entry in grouped.entries) {
      final visible = _onlyRemaining
          ? entry.value.where((item) => !item.isCompleted).toList()
          : entry.value;

      if (visible.isEmpty) continue;

      cards
        ..add(
          ChecklistCategoryCard(
            category: entry.key,
            items: visible,
            progress: ChecklistProgress.of(entry.value),
            onToggle: _toggle,
          ),
        )
        ..add(SizedBox(height: AppSpacing.standard));
    }

    return SafeArea(
      child: ListView(
        padding: phrScreenInsets + EdgeInsets.only(bottom: AppSpacing.section),
        children: [
          SizedBox(height: AppSpacing.standard),
          ChecklistProgressHero(progress: overall),
          SizedBox(height: AppSpacing.group),
          Wrap(
            spacing: AppSpacing.tight,
            children: [
              ChoiceChip(
                label: Text(l10n.checklistEverything),
                selected: !_onlyRemaining,
                onSelected: (_) {
                  setState(() => _onlyRemaining = false);
                },
              ),
              ChoiceChip(
                label: Text(l10n.checklistStillToDo(overall.remaining)),
                selected: _onlyRemaining,
                onSelected: (_) {
                  setState(() => _onlyRemaining = true);
                },
              ),
            ],
          ),
          SizedBox(height: AppSpacing.standard),
          if (cards.isEmpty)
            AppEmptyView(
              title: l10n.checklistEverythingDoneTitle,
              message: l10n.checklistEverythingDoneMessage,
            )
          else
            ...cards,
          SizedBox(height: AppSpacing.tight),
          Text(
            l10n.checklistSafetyNote,
            textAlign: TextAlign.center,
            style: context.text.bodySmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
