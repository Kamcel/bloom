import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';

import 'package:bloom/features/home/presentation/widgets/home_card.dart';
import 'package:bloom/features/home/presentation/widgets/home_text.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Mood check-in: a soft badge on the left, a gentle prompt on the right.
///
/// Today's mood is shown in words, taken from the enum's name. If you give
/// `MoodType` its own emoji or label later, swap [_moodWords] for it.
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

  static String _moodWords(MoodType mood) => humanise(mood.name);

  @override
  Widget build(BuildContext context) {
    final checkedIn = mood != null;
    final lavender = AppColor.deepLavender;

    final title = checkedIn
        ? 'You’re feeling ${_moodWords(mood!)} today'
        : 'How are you feeling today?';
    final message = checkedIn
        ? 'Thanks for checking in. It’s good to notice how you feel.'
        : 'A quick check-in helps you notice how you’re doing.';

    return HomeCard(
      onTap: onTap,
      semanticLabel: '$title. $message',
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          // Soft lavender wedge behind the badge, like a half-moon.
          Container(
            width: 112,
            padding: EdgeInsets.symmetric(vertical: AppSpacing.group),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  lavender.withValues(alpha: 0.10),
                  lavender.withValues(alpha: 0.22),
                ],
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.colors.card,
                    boxShadow: [
                      BoxShadow(
                        color: lavender.withValues(alpha: 0.25),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: PhosphorIcon(
                      checkedIn
                          ? PhosphorIconsFill.smiley
                          : PhosphorIconsRegular.smiley,
                      color: lavender,
                      size: 34,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  checkedIn ? 'Checked in today' : 'Not yet today',
                  textAlign: TextAlign.center,
                  style: context.text.labelSmall?.copyWith(
                    color: AppColor.deepPlum.withValues(alpha: 0.8),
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
                            fontWeight: FontWeight.w700,
                            height: 1.25,
                          ),
                        ),
                        SizedBox(height: AppSpacing.tight),
                        Text(
                          message,
                          style: context.text.bodySmall?.copyWith(
                            color: context.colors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: AppSpacing.tight),
                  PhosphorIcon(
                    PhosphorIconsRegular.arrowRight,
                    color: AppColor.deepPlum.withValues(alpha: 0.7),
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
