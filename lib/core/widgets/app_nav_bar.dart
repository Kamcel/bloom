import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class AppNavBar extends StatefulWidget {
  const AppNavBar({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final void Function(int) onTap;

  @override
  State<AppNavBar> createState() => _AppNavBarState();
}

class _AppNavBarState extends State<AppNavBar> {
  final icons = const [
    PhosphorIconsRegular.house,
    PhosphorIconsRegular.baby,
    PhosphorIconsRegular.heart,
    PhosphorIconsRegular.bookOpen,
    PhosphorIconsRegular.userCircle,
  ];

  final activeIcons = const [
    PhosphorIconsFill.house,
    PhosphorIconsFill.baby,
    PhosphorIconsFill.heart,
    PhosphorIconsFill.bookOpen,
    PhosphorIconsFill.userCircle,
  ];

  final names = const ['Home', 'My Pregnancy', 'Support', 'Learn', 'Profile'];

  int _selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return GNav(
      style: GnavStyle.google,
      backgroundColor: colors.primaryContainer,
      haptic: true,
      tabBorderRadius: 200,
      selectedIndex: _selectedIndex,
      onTabChange: (index) {
        setState(() {
          _selectedIndex = index;
        });
      },
      gap: 8,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      tabs: List.generate(
        icons.length,
        (index) => GButton(
          icon: _selectedIndex == index ? activeIcons[index] : icons[index],
          text: names[index],
        ),
      ),
    );
  }
}
