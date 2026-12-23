import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

class MainScreenAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String subTitle;
  const MainScreenAppBar({
    super.key,
    required this.title,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AppBar(
      backgroundColor: colors.surface,
      automaticallyImplyLeading: false,
      // Two-line title needs more than the default 56 high toolbar.
      toolbarHeight: _height,
      // Scales down instead of overflowing on small screens or large text.
      title: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: context.text.headlineLarge),
            const SizedBox(height: AppSpacing.tight),
            Text(subTitle, style: context.text.bodySmall),
          ],
        ),
      ),
    );
  }

  static const double _height = 96;

  @override
  Size get preferredSize => const Size.fromHeight(_height);
}
