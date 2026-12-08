import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';

/// Home-screen hero button that starts a movement session.
/// Standalone: needs only [onTap]. Sizes come from the design tokens.
class MovementRingButton extends StatelessWidget {
  final VoidCallback? onTap;
  final double diameter;

  const MovementRingButton({super.key, this.onTap, this.diameter = 280});

  @override
  Widget build(BuildContext context) {
    final inner = diameter * 0.74;
    return Semantics(
      button: true,
      label: 'Start new movement session',
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: diameter,
          height: diameter,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColor.pinkTint,
          ),
          alignment: Alignment.center,
          child: Container(
            width: inner,
            height: inner,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).colorScheme.surfaceContainerLowest,
              boxShadow: const [
                BoxShadow(
                  color: AppColor.pinkTint,
                  blurRadius: AppSpacing.group,
                  spreadRadius: AppSpacing.tight,
                ),
              ],
            ),
            child: Center(
              child: Icon(
                Icons.directions_walk,
                size: inner * 0.42,
                color: AppColor.dustyPink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
