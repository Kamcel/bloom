import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';
import 'package:bloom/features/my_pregnancy/presentation/utils/pregnancy_formatters.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/section_heading.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/stat_card.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/stat_grid.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class PregnancyGlanceSection extends StatelessWidget {
  const PregnancyGlanceSection({super.key, required this.week});

  final PregnancyWeekData week;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cardColor = context.colors.card;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: l10n.pregnancyGlanceTitle,
          subtitle: l10n.pregnancyGlanceSubtitle,
        ),
        StatGrid(
          children: [
            StatCard(
              statIcon: const Icon(Icons.straighten_rounded),
              title: l10n.pregnancySize,
              stat: formatMeasurement(
                week.fetalLength,
                notAvailable: l10n.pregnancyNotAvailable,
              ),
              backgroundColor: cardColor,
            ),
            StatCard(
              statIcon: const Icon(Icons.monitor_weight_outlined),
              title: l10n.pregnancyWeight,
              stat: formatMeasurement(
                week.fetalWeight,
                notAvailable: l10n.pregnancyNotAvailable,
              ),
              backgroundColor: cardColor,
            ),
            StatCard(
              statIcon: const Icon(Icons.science_outlined),
              title: l10n.pregnancyHcg,
              stat: formatRange(
                week.hcgRange,
                notAvailable: l10n.pregnancyNotAvailable,
              ),
              backgroundColor: cardColor,
            ),
            StatCard(
              statIcon: const Icon(Icons.favorite_outline_rounded),
              title: l10n.pregnancyHeartRate,
              stat: formatHeartRate(
                week,
                notAvailable: l10n.pregnancyNotAvailable,
              ),
              backgroundColor: cardColor,
            ),
          ],
        ),
      ],
    );
  }
}