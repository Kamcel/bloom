import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';

/// Two-column grid of equal-width tiles.
///
/// The padding sits OUTSIDE the LayoutBuilder, so [constraints.maxWidth] is
/// the width the Wrap really has. Measuring before the padding made two
/// tiles slightly too wide to fit on one line, so they wrapped into a column.
class StatGrid extends StatelessWidget {
  const StatGrid({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    const spacing = AppSpacing.standard;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.standard),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // floorToDouble avoids a rounding error pushing tile two to line two.
          final tileWidth = ((constraints.maxWidth - spacing) / 2)
              .floorToDouble();

          return Wrap(
            spacing: spacing,
            runSpacing: spacing,
            children: [
              for (final child in children)
                SizedBox(width: tileWidth, child: child),
            ],
          );
        },
      ),
    );
  }
}
