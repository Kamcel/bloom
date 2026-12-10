import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';
import 'package:flutter/material.dart';

class WeekOverview extends StatelessWidget {
  const WeekOverview({super.key, required this.week});

  final PregnancyWeekData week;

  @override
  Widget build(BuildContext context) {
    final isBeforeConception = week.weekNumber <= 2;
    final imagePath = isBeforeConception
        ? 'assets/images/bloom_illustration_no_mask.webp'
        : week.fetalAssetPath;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.standard),
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.card,
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.standard),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Week ${week.weekNumber}',
                style: context.text.headlineMedium,
              ),
              const SizedBox(height: AppSpacing.tight),
              Text(
                isBeforeConception
                    ? 'Your pregnancy journey is beginning'
                    : week.fetalStageLabel ?? week.fruitName,
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.standard),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.feature),
                child: Image.asset(
                  imagePath,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => Container(
                    height: 180,
                    alignment: Alignment.center,
                    color: context.colors.card,
                    child: Icon(
                      Icons.child_friendly_rounded,
                      size: 64,
                      color: context.colors.icon,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
