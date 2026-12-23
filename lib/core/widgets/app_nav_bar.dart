import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class AppNavBar extends StatelessWidget {
  const AppNavBar({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const icons = [
    PhosphorIconsRegular.house,
    PhosphorIconsRegular.baby,
    PhosphorIconsRegular.heart,
    PhosphorIconsRegular.thermometer,
    PhosphorIconsRegular.userCircle,
  ];

  static const activeIcons = [
    PhosphorIconsFill.house,
    PhosphorIconsFill.baby,
    PhosphorIconsFill.heart,
    PhosphorIconsFill.thermometer,
    PhosphorIconsFill.userCircle,
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final names = [
      l10n.navHome,
      l10n.navMyPregnancy,
      l10n.navSupport,
      l10n.navTools,
      l10n.navProfile,
    ];

    // Tighter tabs on narrow phones, and capped text scaling, so the longest
    // label always fits on one row.
    final narrow = MediaQuery.sizeOf(context).width < 360;

    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: GNav(
          style: GnavStyle.google,
          backgroundColor: colors.surface,
          activeColor: colors.primary,
          color: colors.primary,
          textStyle: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: colors.primary, fontWeight: FontWeight.w600),
          iconSize: 24,
          haptic: true,
          tabBorderRadius: 200,
          selectedIndex: currentIndex,
          onTabChange: onTap,
          gap: 4,
          padding: EdgeInsets.symmetric(
            horizontal: narrow ? 8 : 12,
            vertical: 20,
          ),
          tabs: List.generate(
            icons.length,
            (index) => GButton(
              icon: currentIndex == index ? activeIcons[index] : icons[index],
              text: names[index],
            ),
          ),
        ),
      ),
    );
  }
}
