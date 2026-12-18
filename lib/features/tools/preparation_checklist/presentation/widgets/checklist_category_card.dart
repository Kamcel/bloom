import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/date_util.dart';
import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_category.dart';
import 'package:bloom/features/tools/preparation_checklist/data/models/preparation_checklist_item.dart';
import 'package:bloom/features/tools/preparation_checklist/presentation/widgets/preparation_checklist_localization.dart';
import 'package:bloom/features/tools/preparation_checklist/presentation/widgets/preparation_checklist_progress.dart';
import 'package:bloom/features/tools/preparation_checklist/presentation/widgets/preparation_checklist_style.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class ChecklistCategoryCard extends StatelessWidget {
  const ChecklistCategoryCard({
    super.key,
    required this.category,
    required this.items,
    required this.progress,
    required this.onToggle,
  });

  final PreparationChecklistCategory category;
  final List<PreparationChecklistItem> items;
  final ChecklistProgress progress;
  final ValueChanged<PreparationChecklistItem> onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final accent = category.accent(context);

    return Material(
      color: context.colors.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.feature),
        side: BorderSide(color: accent.withValues(alpha: 0.2)),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          key: PageStorageKey<String>('checklist_${category.name}'),
          initiallyExpanded: true,
          shape: const Border(),
          collapsedShape: const Border(),
          tilePadding: EdgeInsets.symmetric(
            horizontal: AppSpacing.standard,
            vertical: AppSpacing.tight / 2,
          ),
          childrenPadding: EdgeInsets.zero,
          leading: _IconTile(icon: category.icon, color: accent),
          title: Text(
            category.localizedTitle(l10n),
            style: context.text.titleMedium,
          ),
          subtitle: Padding(
            padding: EdgeInsets.only(top: AppSpacing.tight),
            child: _CategoryProgress(progress: progress, accent: accent),
          ),
          children: [
            for (var i = 0; i < items.length; i++) ...[
              Divider(
                height: 1,
                indent: AppSpacing.standard,
                endIndent: AppSpacing.standard,
                color: context.colors.textSecondary.withValues(alpha: 0.12),
              ),
              _ItemRow(
                item: items[i],
                accent: accent,
                onTap: () => onToggle(items[i]),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(child: PhosphorIcon(icon, color: color, size: 24)),
    );
  }
}

class _CategoryProgress extends StatelessWidget {
  const _CategoryProgress({required this.progress, required this.accent});

  final ChecklistProgress progress;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: progress.fraction),
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 6,
                color: accent,
                backgroundColor: accent.withValues(alpha: 0.14),
              ),
            ),
          ),
        ),
        SizedBox(width: AppSpacing.tight + 4),
        if (progress.isComplete)
          PhosphorIcon(PhosphorIconsFill.checkCircle, color: accent, size: 18)
        else
          Text(
            '${progress.completed}/${progress.total}',
            style: context.text.labelMedium?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
      ],
    );
  }
}

class _ItemRow extends StatelessWidget {
  const _ItemRow({
    required this.item,
    required this.accent,
    required this.onTap,
  });

  final PreparationChecklistItem item;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final done = item.isCompleted;
    final secondary = context.colors.textSecondary;
    final completedAt = item.completedAt;
    final timing = item.localizedTiming(l10n);

    return MergeSemantics(
      child: Semantics(
        checked: done,
        inMutuallyExclusiveGroup: false,
        label: item.localizedTitle(l10n),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.standard),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: _TickCircle(done: done, accent: accent),
                ),
                SizedBox(width: AppSpacing.standard),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 200),
                        style: (context.text.titleSmall ?? const TextStyle())
                            .copyWith(
                              color: done
                                  ? secondary
                                  : context.colors.textPrimary,
                              decoration: done
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              decorationColor: secondary,
                            ),
                        child: Text(item.localizedTitle(l10n)),
                      ),
                      SizedBox(height: AppSpacing.tight / 2),
                      Text(
                        item.localizedDescription(l10n),
                        style: context.text.bodySmall?.copyWith(
                          color: secondary,
                          height: 1.45,
                        ),
                      ),
                      if (done && completedAt != null) ...[
                        SizedBox(height: AppSpacing.tight),
                        Text(
                          l10n.checklistCompletedOn(completedAt.dateFormat()),
                          style: context.text.labelSmall?.copyWith(
                            color: accent,
                          ),
                        ),
                      ] else if (!done && timing != null) ...[
                        SizedBox(height: AppSpacing.tight),
                        _TimingChip(label: timing, accent: accent),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TickCircle extends StatelessWidget {
  const _TickCircle({required this.done, required this.accent});

  final bool done;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done ? accent : Colors.transparent,
        border: Border.all(
          color: done ? accent : accent.withValues(alpha: 0.55),
          width: 2,
        ),
      ),
      child: AnimatedScale(
        scale: done ? 1 : 0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutBack,
        child: Center(
          child: PhosphorIcon(
            PhosphorIconsBold.check,
            color: context.colors.onPrimary,
            size: 16,
          ),
        ),
      ),
    );
  }
}

class _TimingChip extends StatelessWidget {
  const _TimingChip({required this.label, required this.accent});

  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: ShapeDecoration(
        shape: const StadiumBorder(),
        color: accent.withValues(alpha: 0.1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PhosphorIcon(PhosphorIconsRegular.clock, color: accent, size: 14),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: context.text.labelSmall?.copyWith(color: accent),
            ),
          ),
        ],
      ),
    );
  }
}
