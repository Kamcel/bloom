import 'package:bloom/core/widgets/ticket_card.dart';
import 'package:bloom/core/theme/app_colors.dart';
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
    final status = checkedIn ? l10n.homeMoodCheckedIn : l10n.homeMoodNotYet;

    return TicketCard(
      onTap: onTap,
      color: AppColor.paleLilac,
      semanticLabel: '$title. $status',
      footer: status,
      title: Text(
        title,
        style: context.text.headlineMedium?.copyWith(color: HomeInk.text),
      ),
      art: TicketArt(
        child: checkedIn
            ? MoodImage(mood: mood!, size: 60)
            : const PhosphorIcon(
                PhosphorIconsRegular.smiley,
                color: lavender,
                size: 40,
              ),
      ),
    );
  }
}
