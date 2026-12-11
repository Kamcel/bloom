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

  static const names = ['Home', 'Pregnancy', 'Support', 'Tools', 'Profile'];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return GNav(
      style: GnavStyle.google,
      backgroundColor: colors.surface,
      activeColor: colors.primary,
      color: colors.primary,
      iconSize: 24,
      haptic: true,
      tabBorderRadius: 200,
      selectedIndex: currentIndex,
      onTabChange: onTap,
      gap: 4,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
      tabs: List.generate(
        icons.length,
        (index) => GButton(
          icon: currentIndex == index ? activeIcons[index] : icons[index],
          text: names[index],
        ),
      ),
    );
  }
}
