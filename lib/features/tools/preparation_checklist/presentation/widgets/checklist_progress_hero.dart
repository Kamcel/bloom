import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/preparation_checklist/presentation/widgets/preparation_checklist_progress.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class ChecklistProgressHero extends StatelessWidget {
  const ChecklistProgressHero({super.key, required this.progress});

  final ChecklistProgress progress;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final onPrimary = context.colors.onPrimary;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.feature),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColor.deepLavender, AppColor.primaryDeep],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -36,
            top: -36,
            child: _Bubble(size: 140, alpha: 0.10, color: onPrimary),
          ),
          Positioned(
            left: -20,
            bottom: -50,
            child: _Bubble(size: 110, alpha: 0.07, color: onPrimary),
          ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.group),
            child: Row(
              children: [
                _Ring(progress: progress),
                SizedBox(width: AppSpacing.group),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        progress.isComplete
                            ? l10n.checklistAllDone
                            : l10n.checklistGettingOrganised,
                        style: context.text.titleLarge?.copyWith(
                          color: onPrimary,
                        ),
                      ),
                      SizedBox(height: AppSpacing.tight),
                      Text(
                        l10n.checklistProgressCount(
                          progress.completed,
                          progress.total,
                        ),
                        style: context.text.titleSmall?.copyWith(
                          color: onPrimary.withValues(alpha: 0.9),
                        ),
                      ),
                      SizedBox(height: AppSpacing.tight),
                      Text(
                        encouragementFor(l10n, progress),
                        style: context.text.bodySmall?.copyWith(
                          color: onPrimary.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Ring extends StatelessWidget {
  const _Ring({required this.progress});

  final ChecklistProgress progress;

  @override
  Widget build(BuildContext context) {
    final onPrimary = context.colors.onPrimary;

    return SizedBox.square(
      dimension: 88,
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: progress.fraction),
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
        builder: (context, value, _) {
          return Stack(
            fit: StackFit.expand,
            children: [
              CircularProgressIndicator(
                value: value,
                strokeWidth: 8,
                strokeCap: StrokeCap.round,
                color: onPrimary,
                backgroundColor: onPrimary.withValues(alpha: 0.2),
              ),
              Center(
                child: progress.isComplete
                    ? PhosphorIcon(
                        PhosphorIconsFill.checkCircle,
                        color: onPrimary,
                        size: 36,
                      )
                    : Text(
                        '${(value * 100).round()}%',
                        style: context.text.titleLarge?.copyWith(
                          color: onPrimary,
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.size, required this.alpha, required this.color});

  final double size;
  final double alpha;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: alpha),
      ),
    );
  }
}
