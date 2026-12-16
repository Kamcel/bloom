import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/home/presentation/widgets/home_card.dart';
import 'package:bloom/features/profile/presentation/widgets/profile_display.dart';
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

    return HomeCard(
      onTap: onTap,
      color: AppColor.mintGreen,
      semanticLabel: '$title $subtitle',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: context.text.titleLarge?.copyWith(
              color: HomeInk.text,
              fontWeight: FontWeight.w700,
              height: 1.2,
            ),
          ),
          SizedBox(height: AppSpacing.tight),
          Text(
            subtitle,
            style: context.text.bodyMedium?.copyWith(color: HomeInk.soft),
          ),
          SizedBox(height: AppSpacing.standard),
          Row(
            children: [
              _Faces(names: contactNames, maxShown: _maxShown),
              SizedBox(width: AppSpacing.standard),
              HomePill(
                label: hasPeople
                    ? l10n.homeSafetyReachOut
                    : l10n.homeSafetyAddSomeone,
                icon: hasPeople
                    ? PhosphorIconsRegular.phone
                    : PhosphorIconsRegular.plus,
                foreground: HomeInk.text,
                background: HomeInk.frost,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Faces extends StatelessWidget {
  const _Faces({required this.names, required this.maxShown});

  final List<String> names;
  final int maxShown;

  static const double _size = 38;
  static const double _overlap = 24;

  static const _tints = [
    AppColor.pastelPink,
    AppColor.paleLilac,
    AppColor.softPurple,
  ];

  @override
  Widget build(BuildContext context) {
    if (names.isEmpty) {
      return Container(
        width: _size,
        height: _size,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: HomeInk.frost,
        ),
        child: const Center(
          child: PhosphorIcon(
            PhosphorIconsRegular.userPlus,
            size: 18,
            color: HomeInk.text,
          ),
        ),
      );
    }

    final shown = names.take(maxShown).toList();
    final extra = names.length - shown.length;
    final count = shown.length + (extra > 0 ? 1 : 0);

    return SizedBox(
      height: _size,
      width: _size + (count - 1) * _overlap,
      child: Stack(
        children: [
          for (var i = 0; i < shown.length; i++)
            Positioned(
              left: i * _overlap,
              child: _Face(
                color: _tints[i % _tints.length],
                label: initialsFor(shown[i]),
              ),
            ),
          if (extra > 0)
            Positioned(
              left: shown.length * _overlap,
              child: _Face(color: Colors.white, label: '+$extra'),
            ),
        ],
      ),
    );
  }
}

class _Face extends StatelessWidget {
  const _Face({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _Faces._size,
      height: _Faces._size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        border: Border.all(color: AppColor.mintGreen, width: 2.5),
      ),
      child: Center(
        child: Text(
          label,
          style: context.text.labelMedium?.copyWith(
            color: HomeInk.text,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
