import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/tools/phr/presentation/widgets/phr_ui.dart';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

/// Header used by every PHR screen: round back button, title, optional actions.
class PhrAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PhrAppBar({super.key, required this.title, this.actions = const []});

  final String title;
  final List<Widget> actions;

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.card,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: preferredSize.height,
          child: Padding(
            padding: AppInsets.screenHorizontal,
            child: Row(
              children: [
                const _BackCircle(),
                SizedBox(width: AppSpacing.standard),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.text.titleLarge,
                  ),
                ),
                ...actions,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BackCircle extends StatelessWidget {
  const _BackCircle();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Back',
      child: Material(
        color: context.colors.primarySoft,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => Navigator.of(context).maybePop(),
          child: SizedBox.square(
            dimension: 44,
            child: Center(
              child: PhosphorIcon(
                PhosphorIconsRegular.caretLeft,
                color: context.colors.textPrimary,
                size: 22,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Filled "+" button. Circle in app bars, rounded square inside cards.
class PhrAddButton extends StatelessWidget {
  const PhrAddButton({
    super.key,
    required this.color,
    required this.onTap,
    this.size = 44,
    this.rounded = false,
  });

  final Color color;
  final VoidCallback onTap;
  final double size;

  /// Rounded square (category cards) instead of a circle (app bar).
  final bool rounded;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Add record',
      child: Material(
        color: color,
        shape: rounded
            ? RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(kPhrControlRadius),
              )
            : const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: size,
            child: Center(
              child: PhosphorIcon(
                PhosphorIconsBold.plus,
                color: context.colors.onPrimary,
                size: 22,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
