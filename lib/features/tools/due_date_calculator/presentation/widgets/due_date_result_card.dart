import 'package:bloom/core/models/dating_result.dart';
import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/date_util.dart';
import 'package:bloom/core/utils/edd_calculator.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/widgets/due_date_calculator_style.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/widgets/due_date_milestones.dart';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// What she sees after tapping Calculate: the due date, how far along she is,
/// the milestones, and the core note about how reliable the date is.
///
/// Every number comes from core `edd_calculator.dart` (`gestationalAge`,
/// `trimester`, `daysUntilDue`) except the 12-week date, which core doesn't
/// have. The "less reliable" message for irregular cycles is core's own
/// `DatingResult.note`, shown once below.
class DueDateResultCard extends StatelessWidget {
  const DueDateResultCard({super.key, required this.result, this.now});

  final DatingResult result;

  /// For tests and previews. Defaults to the current time.
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final note = result.note;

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
            title: 'About this date',
            body: note,
          ),
        ],
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.result, required this.now});

  final DatingResult result;
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final onPrimary = context.colors.onPrimary;
    final age = gestationalAge(result.edd, now: now);

    // gestationalAge clamps at 0, so a due date more than 40 weeks away
    // would silently read "0 weeks". Say so instead.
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
            'Estimated due date'.toUpperCase(),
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
              result.confidence.uiLabel,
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
                      ? 'Your dates need a second look'
                      : formatGestationalAge(age.weeks, age.days),
                  textAlign: TextAlign.center,
                  style: context.text.titleMedium?.copyWith(color: onPrimary),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.tight),
          Text(
            datesLookOff
                ? 'They put the start of your pregnancy in the future.'
                : 'is how far along you are today '
                      '(trimester ${trimester(result.edd, now: now)})',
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
          Text('Milestones', style: context.text.titleMedium),
          SizedBox(height: AppSpacing.standard),
          _MilestoneRow(
            icon: reached
                ? PhosphorIconsFill.checkCircle
                : PhosphorIconsRegular.circle,
            title: '12 weeks',
            date: twelveWeeksDate(edd).dateFormat(),
            detail: reached
                ? 'Reached'
                : 'Estimated ${relativeDays(daysUntilTwelveWeeks(edd, now: now))}',
          ),
          SizedBox(height: AppSpacing.standard),
          _MilestoneRow(
            icon: PhosphorIconsRegular.calendarHeart,
            title: 'Due date',
            date: edd.dateFormat(),
            detail: 'Estimated ${relativeDays(daysUntilDue(edd, now: now))}',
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
        Text(
          detail,
          style: context.text.labelMedium?.copyWith(
            color: context.colors.textSecondary,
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
