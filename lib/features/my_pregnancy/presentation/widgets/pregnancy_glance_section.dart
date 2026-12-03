import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';
import 'package:bloom/features/my_pregnancy/presentation/utils/pregnancy_formatters.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/section_heading.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/stat_card.dart';
import 'package:bloom/features/my_pregnancy/presentation/widgets/stat_grid.dart';
import 'package:flutter/material.dart';

/// "Pregnancy at a glance": heading plus the four reference tiles.
class PregnancyGlanceSection extends StatelessWidget {
  const PregnancyGlanceSection({super.key, required this.week});

  final PregnancyWeekData week;

  @override
  Widget build(BuildContext context) {
    final cardColor = context.colors.card;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          title: 'Pregnancy at a glance',
          subtitle: 'General reference information for this week.',
        ),
        StatGrid(
          children: [
            StatCard(
              statIcon: const Icon(Icons.straighten_rounded),
              title: 'Size',
              stat: formatMeasurement(week.fetalLength),
              backgroundColor: cardColor,
            ),
            StatCard(
              statIcon: const Icon(Icons.monitor_weight_outlined),
              title: 'Weight',
              stat: formatMeasurement(week.fetalWeight),
              backgroundColor: cardColor,
            ),
            StatCard(
              statIcon: const Icon(Icons.science_outlined),
              title: 'HCG',
              stat: formatRange(week.hcgRange),
              backgroundColor: cardColor,
            ),
            StatCard(
              statIcon: const Icon(Icons.favorite_outline_rounded),
              title: 'Heart rate',
              stat: formatHeartRate(week),
              backgroundColor: cardColor,
            ),
          ],
        ),
      ],
    );
  }
}
