import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';

/// Lays cards out two to a row, with equal widths and equal heights per row.
/// Rows of Expanded (rather than a measured Wrap) so the widths can never be
/// off by a pixel and fall back into a single column.
class SupportFeatureGrid extends StatelessWidget {
  const SupportFeatureGrid({super.key, required this.children});

  static const int _perRow = 2;

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var start = 0; start < children.length; start += _perRow) ...[
          if (start > 0) const SizedBox(height: AppSpacing.standard),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = start; i < start + _perRow; i++) ...[
                  if (i > start) const SizedBox(width: AppSpacing.standard),
                  Expanded(
                    child: i < children.length
                        ? children[i]
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}
