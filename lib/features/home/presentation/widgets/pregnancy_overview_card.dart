import 'dart:math' as math;

import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/core/utils/edd_calculator.dart';
import 'package:bloom/features/home/presentation/widgets/home_baby_size.dart';
import 'package:bloom/features/home/presentation/widgets/home_card.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class PregnancyOverviewCard extends StatelessWidget {
  const PregnancyOverviewCard({
    super.key,
    required this.dueDate,
    required this.onTap,
    this.babySize,
    this.now,
  });

  final DateTime? dueDate;
  final VoidCallback onTap;
  final BabySize? babySize;
  final DateTime? now;

  static const double _ring = 132;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final edd = dueDate;

    if (edd == null) {
      // Keep the missing-date state actionable. The whole card opens the
      // same calculator used by every other due-date entry point.
      return HomeCard(
        onTap: onTap,
        semanticLabel:
            '${l10n.homeYourPregnancy}. ${l10n.homeDueDateUnavailable}. '
            'Tap to add or update your due date.',
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.homeYourPregnancy,
                    style: context.text.titleMedium,
                  ),
                  SizedBox(height: AppSpacing.tight),
                  Text(
                    l10n.homeDueDateUnavailable,
                    style: context.text.bodyMedium?.copyWith(
                      color: context.colors.textSecondary,
                    ),
                  ),
                  SizedBox(height: AppSpacing.tight),
                  Text(
                    'Tap to add your due date',
                    style: context.text.labelLarge?.copyWith(
                      color: context.colors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSpacing.tight),
            Icon(
              PhosphorIconsRegular.calendarPlus,
              size: 30,
              color: context.colors.primary,
            ),
          ],
        ),
      );
    }

    final age = gestationalAge(edd, now: now);
    final toGo = daysUntilDue(edd, now: now);
    final progress = ((age.weeks * 7 + age.days) / 280).clamp(0.0, 1.0);

    final weeksLabel = l10n.homeWeeks(age.weeks);
    final extra = age.days > 0 ? l10n.homeExtraDays(age.days) : null;

    final daysLabel = toGo > 0
        ? l10n.homeDaysToGo(toGo)
        : toGo == 0
        ? l10n.homeDueToday
        : l10n.homePastDue;

    final trimesterLabel = l10n.homeTrimester(trimester(edd, now: now));

    const ink = HomeInk.text;

    return HomeCard(
      onTap: onTap,
      semanticLabel:
          '${l10n.homeYourPregnancy}. $weeksLabel'
          '${extra == null ? '' : ' $extra'}. '
          '$daysLabel. ${l10n.homeBabyGrowing}.',
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          AppColor.pastelPink,
          Color.alphaBlend(
            AppColor.softPurple.withValues(alpha: 0.38),
            AppColor.pastelPink,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomePill(label: trimesterLabel),
                SizedBox(height: AppSpacing.standard),
                Text(
                  weeksLabel,
                  style: context.text.headlineLarge?.copyWith(
                    color: ink,
                    fontSize: 38,
                    fontWeight: FontWeight.w800,
                    height: 1.05,
                    letterSpacing: -0.8,
                  ),
                ),
                if (extra != null)
                  Text(
                    extra,
                    style: context.text.titleSmall?.copyWith(
                      color: HomeInk.soft,
                    ),
                  ),
                SizedBox(height: AppSpacing.tight),
                Text(
                  daysLabel,
                  style: context.text.bodyMedium?.copyWith(color: HomeInk.soft),
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.tight),
          _ProgressRing(size: _ring, progress: progress, babySize: babySize),
        ],
      ),
    );
  }
}

class _ProgressRing extends StatelessWidget {
  const _ProgressRing({
    required this.size,
    required this.progress,
    required this.babySize,
  });

  final double size;
  final double progress;
  final BabySize? babySize;

  @override
  Widget build(BuildContext context) {
    const ink = HomeInk.text;
    final inner = size - 28;

    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progress),
            duration: const Duration(milliseconds: 1100),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => CustomPaint(
              size: Size.square(size),
              painter: _RingPainter(
                progress: value,
                track: const Color(0xFFFFFFFF).withValues(alpha: 0.55),
                color: ink.withValues(alpha: 0.78),
                strokeWidth: 8,
              ),
            ),
          ),
          Container(
            width: inner,
            height: inner,
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: ink.withValues(alpha: 0.12),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [_BabyImage(babySize: babySize)],
            ),
          ),
        ],
      ),
    );
  }
}

class _BabyImage extends StatelessWidget {
  const _BabyImage({required this.babySize});

  final BabySize? babySize;

  static const double _size = 80;

  @override
  Widget build(BuildContext context) {
    final fallback = SizedBox.square(
      dimension: _size,
      child: Center(
        child: PhosphorIcon(
          PhosphorIconsRegular.baby,
          size: 32,
          color: AppColor.mutedRose,
        ),
      ),
    );

    final path = babySize?.assetPath;
    if (path == null) return fallback;

    return Image.asset(
      path,
      width: _size,
      height: _size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.progress,
    required this.track,
    required this.color,
    required this.strokeWidth,
  });

  final double progress;
  final Color track;
  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(strokeWidth / 2);

    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = track;

    final progressPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..color = color;

    canvas.drawArc(rect, 0, 2 * math.pi, false, trackPaint);

    if (progress > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        progressPaint,
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress ||
      old.track != track ||
      old.color != color ||
      old.strokeWidth != strokeWidth;
}
