import 'package:bloom/core/widgets/ticket_card.dart';
import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/home/presentation/widgets/home_card.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class SafetyCirclePreviewCard extends StatelessWidget {
  const SafetyCirclePreviewCard({
    super.key,
    required this.contactNames,
    required this.onTap,
  });

  final List<String> contactNames;
  final VoidCallback onTap;

  static const int _maxShown = 3;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hasPeople = contactNames.isNotEmpty;

    final title = l10n.homeSafetyTalkPrompt;
    final subtitle = hasPeople
        ? l10n.homeSafetyTrustedCircle
        : l10n.homeSafetyAddPeople;

    return TicketCard(
      onTap: onTap,
      color: AppColor.mintGreen,
      semanticLabel: '$title $subtitle',
      footer: hasPeople ? l10n.homeSafetyReachOut : l10n.homeSafetyAddSomeone,
      trailing: hasPeople ? '${contactNames.length}' : null,
      title: Text(
        title,
        style: context.text.headlineMedium?.copyWith(color: HomeInk.text),
      ),
      art: TicketArt(
        child: PhosphorIcon(
          hasPeople
              ? PhosphorIconsRegular.phone
              : PhosphorIconsRegular.userPlus,
          color: HomeInk.text,
          size: 40,
        ),
      ),
    );
  }
}
