import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/home/presentation/widgets/home_card.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class DailySupportCard extends StatelessWidget {
  const DailySupportCard({super.key, required this.onTap, this.firstName});

  final VoidCallback onTap;
  final String? firstName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    const ink = HomeInk.text;
    final name = firstName;

    final title = context.text.headlineSmall?.copyWith(
      color: ink,
      fontWeight: FontWeight.w600,
      height: 1.25,
    );

    final semanticTitle = name == null
        ? l10n.homeDailySupportTitle.replaceAll('\n', ' ')
        : '${l10n.homeHey} $name, '
              '${l10n.homeDailySupportTitleWithName.trim()}';

    return HomeCard(
      onTap: onTap,
      semanticLabel: semanticTitle,
      color: AppColor.softPurple,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              style: title,
              children: [
                if (name != null) ...[
                  TextSpan(text: '${l10n.homeHey} '),
                  TextSpan(
                    text: '$name,',
                    style: const TextStyle(fontStyle: FontStyle.italic),
                  ),
                  TextSpan(text: l10n.homeDailySupportTitleWithName),
                ] else
                  TextSpan(text: l10n.homeDailySupportTitle),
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
                label: l10n.homeTakeFiveMinutes,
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
