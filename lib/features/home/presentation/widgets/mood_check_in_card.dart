import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/home/presentation/widgets/home_card.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_image.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class MoodCheckInCard extends StatelessWidget {
  const MoodCheckInCard({
    super.key,
    required this.mood,
    required this.onTap,
    this.assetPath,
  });

  final MoodType? mood;
  final VoidCallback onTap;
  final String? assetPath;

  static String _moodWords(MoodType mood, AppLocalizations l10n) {
    return switch (mood) {
      MoodType.good => l10n.moodGood,
      MoodType.calm => l10n.moodCalm,
      MoodType.okay => l10n.moodOkay,
      MoodType.worried => l10n.moodWorried,
      MoodType.anxious => l10n.moodAnxious,
      MoodType.sad => l10n.moodSad,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final checkedIn = mood != null;

    const lavender = AppColor.deepLavender;

    final title = checkedIn
        ? l10n.homeMoodFeelingToday(_moodWords(mood!, l10n))
        : l10n.moodTrackerPrompt;

    final message = checkedIn ? l10n.homeMoodThanks : l10n.homeMoodQuickCheckIn;

    return HomeCard(
      onTap: onTap,
      color: AppColor.paleLilac,
      semanticLabel: '$title. $message',
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: lavender.withValues(alpha: 0.25),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: checkedIn
                        ? MoodImage(mood: mood!, size: 60)
                        : PhosphorIcon(
                            PhosphorIconsRegular.smiley,
                            color: lavender,
                            size: 34,
                          ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  checkedIn ? l10n.homeMoodCheckedIn : l10n.homeMoodNotYet,
                  textAlign: TextAlign.center,
                  style: context.text.labelSmall?.copyWith(
                    color: HomeInk.soft,
                    fontSize: 10.5,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.standard),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: context.text.titleMedium?.copyWith(
                            color: HomeInk.text,
                            fontWeight: FontWeight.w700,
                            height: 1.25,
                          ),
                        ),
                        SizedBox(height: AppSpacing.tight),
                        Text(
                          message,
                          style: context.text.bodySmall?.copyWith(
                            color: HomeInk.soft,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: AppSpacing.tight),
                  PhosphorIcon(
                    PhosphorIconsRegular.arrowRight,
                    color: HomeInk.text,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
