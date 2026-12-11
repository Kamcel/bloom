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
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Birth Preparation Checklist.
///
/// Reads `preparationChecklistItemsProvider`, a stream of the static catalog
/// merged with saved progress, so a tick shows up the moment it's saved and
/// everything works offline. Writes go through the repository:
/// `setItemCompleted` for a tick, `resetProgress` for "Start over".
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
        showPhrSnack(context, 'Couldn’t save that tick. Please try again.');
      }
    }
  }

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Start over?'),
        content: const Text(
          'This clears every tick. Your checklist stays, so you can begin '
          'again.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: const Text('Clear ticks'),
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
        showPhrSnack(context, 'Couldn’t clear your ticks. Please try again.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(preparationChecklistItemsProvider);
    final hasTicks = items.value?.any((item) => item.isCompleted) ?? false;

    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: CustomAppBar(
        title: 'Birth Checklist',
        actions: [
          PopupMenuButton<void>(
            tooltip: 'More options',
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
                    const Text('Start over'),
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
          message: '$error',
        ),
        data: (list) {
          if (list.isEmpty) {
            return const AppEmptyView(
              title: 'Your checklist is on its way',
              message: 'Items will appear here soon.',
            );
          }
          return _content(context, list);
        },
      ),
    );
  }

  Widget _content(BuildContext context, List<PreparationChecklistItem> list) {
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
                label: const Text('Everything'),
                selected: !_onlyRemaining,
                onSelected: (_) => setState(() => _onlyRemaining = false),
              ),
              ChoiceChip(
                label: Text('Still to do (${overall.remaining})'),
                selected: _onlyRemaining,
                onSelected: (_) => setState(() => _onlyRemaining = true),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.standard),
          if (cards.isEmpty)
            const AppEmptyView(
              title: 'Everything is ticked off',
              message: 'Lovely. Switch to “Everything” to see your full list.',
            )
          else
            ...cards,
          SizedBox(height: AppSpacing.tight),
          Text(
            'This is a general guide, not a packing rule. Ask your maternity '
            'facility what they need, and follow their advice. Ticking items '
            'here is only about getting organised. If you notice any warning '
            'signs, contact your maternity team or get medical help rather than '
            'finishing the list.',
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
