import 'package:bloom/core/models/dating_result.dart';
import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/date_util.dart';
import 'package:bloom/core/utils/edd_calculator.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/widgets/due_date_calculator_style.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/widgets/due_date_milestones.dart';
import 'package:bloom/l10n/app_localizations.dart';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class DueDateResultCard extends StatelessWidget {
  const DueDateResultCard({super.key, required this.result, this.now});

  final DatingResult result;
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final note = _localizedNote(l10n, result.note);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _HeroCard(result: result, now: now),
        SizedBox(height: AppSpacing.standard),
        _MilestonesCard(edd: result.edd, now: now),
        if (note != null && note.trim().isNotEmpty) ...[
          SizedBox(height: AppSpacing.standard),
          _Callout(
            icon: PhosphorIconsRegular.info,
            title: l10n.dueDateAboutDate,
            body: note,
          ),
        ],
      ],
    );
  }

  String? _localizedNote(AppLocalizations l10n, String? note) {
    if (note == null || note.trim().isEmpty) return note;

    if (note.startsWith(
      'This date was provided by you and has not been confirmed',
    )) {
      return l10n.dueDateNoteUserProvided;
    }

    if (note.startsWith('When cycles vary')) {
      return l10n.dueDateNoteIrregularCycles;
    }

    return note;
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.result, required this.now});

  final DatingResult result;
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final onPrimary = context.colors.onPrimary;
    final age = gestationalAge(result.edd, now: now);

    final datesLookOff = daysUntilDue(result.edd, now: now) > 280;

    return Container(
      padding: EdgeInsets.all(AppSpacing.group),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.feature),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColor.deepLavender, AppColor.primaryDeep],
        ),
      ),
      child: Column(
        children: [
          Text(
            l10n.dueDateEstimatedLabel.toUpperCase(),
            style: context.text.labelMedium?.copyWith(
              color: onPrimary.withValues(alpha: 0.85),
              letterSpacing: 1.2,
            ),
          ),
          SizedBox(height: AppSpacing.tight),
          Text(
            result.edd.dateFormat(),
            textAlign: TextAlign.center,
            style: context.text.headlineMedium?.copyWith(color: onPrimary),
          ),
          SizedBox(height: AppSpacing.standard),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: ShapeDecoration(
              shape: const StadiumBorder(),
              color: onPrimary.withValues(alpha: 0.18),
            ),
            child: Text(
              result.confidence.localizedLabel(l10n),
              style: context.text.labelMedium?.copyWith(color: onPrimary),
            ),
          ),
          SizedBox(height: AppSpacing.standard),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PhosphorIcon(PhosphorIconsRegular.baby, color: onPrimary),
              SizedBox(width: AppSpacing.tight),
              Flexible(
                child: Text(
                  datesLookOff
                      ? l10n.dueDateDatesNeedReview
                      : formatGestationalAge(l10n, age.weeks, age.days),
                  textAlign: TextAlign.center,
                  style: context.text.titleMedium?.copyWith(color: onPrimary),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.tight),
          Text(
            datesLookOff
                ? l10n.dueDateFuturePregnancy
                : l10n.dueDateTrimester(trimester(result.edd, now: now)),
            textAlign: TextAlign.center,
            style: context.text.bodySmall?.copyWith(
              color: onPrimary.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}

class _MilestonesCard extends StatelessWidget {
  const _MilestonesCard({required this.edd, required this.now});

  final DateTime edd;
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final reached = hasReachedTwelveWeeks(edd, now: now);

    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
        border: Border.all(
          color: context.colors.textSecondary.withValues(alpha: 0.15),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.dueDateMilestones, style: context.text.titleMedium),
          SizedBox(height: AppSpacing.standard),
          _MilestoneRow(
            icon: reached
                ? PhosphorIconsFill.checkCircle
                : PhosphorIconsRegular.circle,
            title: l10n.dueDateTwelveWeeks,
            date: twelveWeeksDate(edd).dateFormat(),
            detail: reached
                ? l10n.dueDateReached
                : l10n.dueDateEstimated(
                    relativeDays(l10n, daysUntilTwelveWeeks(edd, now: now)),
                  ),
          ),
          SizedBox(height: AppSpacing.standard),
          _MilestoneRow(
            icon: PhosphorIconsRegular.calendarHeart,
            title: l10n.dueDateDueDate,
            date: edd.dateFormat(),
            detail: l10n.dueDateEstimated(
              relativeDays(l10n, daysUntilDue(edd, now: now)),
            ),
          ),
        ],
      ),
    );
  }
}

class _MilestoneRow extends StatelessWidget {
  const _MilestoneRow({
    required this.icon,
    required this.title,
    required this.date,
    required this.detail,
  });

  final IconData icon;
  final String title;
  final String date;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: context.colors.primarySoft,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: PhosphorIcon(icon, color: context.colors.primary, size: 22),
          ),
        ),
        SizedBox(width: AppSpacing.standard),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.text.titleSmall),
              Text(
                date,
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        Flexible(
          child: Text(
            detail,
            textAlign: TextAlign.end,
            style: context.text.labelMedium?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}

class _Callout extends StatelessWidget {
  const _Callout({required this.icon, required this.title, required this.body});

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.primarySoft,
        borderRadius: AppRadius.cardAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhosphorIcon(icon, color: context.colors.primary, size: 22),
          SizedBox(width: AppSpacing.standard),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.text.titleSmall),
                SizedBox(height: AppSpacing.tight),
                Text(
                  body,
                  style: context.text.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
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
