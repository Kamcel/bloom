import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/home/presentation/widgets/home_card.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// A warm, personal nudge toward a calm moment.
///
/// The pill says "Take 5 minutes" and the card opens the Support area, so it
/// promises nothing the app doesn't have.
class DailySupportCard extends StatelessWidget {
  const DailySupportCard({super.key, required this.onTap, this.firstName});

  final VoidCallback onTap;
  final String? firstName;

  @override
  Widget build(BuildContext context) {
    const ink = HomeInk.text;
    final name = firstName;

    final title = context.text.headlineSmall?.copyWith(
      color: ink,
      fontWeight: FontWeight.w600,
      height: 1.25,
    );

    return HomeCard(
      onTap: onTap,
      semanticLabel: name == null
          ? 'Take a moment for yourself. A little support for today.'
          : 'Hey $name, take a moment for yourself. A little support for '
                'today.',
      color: AppColor.softPurple,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              style: title,
              children: [
                if (name != null) ...[
                  const TextSpan(text: 'Hey '),
                  TextSpan(
                    text: '$name,',
                    style: const TextStyle(fontStyle: FontStyle.italic),
                  ),
                  const TextSpan(text: '\ntake a moment for yourself'),
                ] else
                  const TextSpan(text: 'Take a moment\nfor yourself'),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.standard),
          Row(
            children: [
              PhosphorIcon(
                PhosphorIconsRegular.flowerLotus,
                color: ink,
                size: 26,
              ),
              SizedBox(width: AppSpacing.tight + 4),
              HomePill(
                label: 'Take 5 minutes',
                foreground: ink,
                background: HomeInk.frost,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
