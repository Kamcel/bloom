import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

/// A plain, un-animated placeholder block for loading views.
/// Shared by every feature, so it lives in core.
class BlankBox extends StatelessWidget {
  const BlankBox({super.key, this.width, this.height, this.radius});

  final double? width;
  final double? height;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(radius ?? AppRadius.card),
      ),
    );
  }
}
