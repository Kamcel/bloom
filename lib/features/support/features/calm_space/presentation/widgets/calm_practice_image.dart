import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/presentation/utils/calm_practice_presentation.dart';
import 'package:flutter/material.dart';

/// A practice's picture. Until pictures are added it shows a soft tinted block
/// with a placeholder icon. Every place that shows a practice uses this.
class CalmPracticeImage extends StatelessWidget {
  const CalmPracticeImage({
    super.key,
    required this.practiceId,
    this.size = 56,
    this.width,
    this.radius = 16,
  });

  final CalmPracticeId practiceId;

  /// Height, and width too unless [width] is given.
  final double size;
  final double? width;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final asset = practiceId.imageAsset;
    final placeholder = _Placeholder(
      practiceId: practiceId,
      size: size,
      width: width,
      radius: radius,
    );

    return ExcludeSemantics(
      child: asset == null
          ? placeholder
          : ClipRRect(
              borderRadius: BorderRadius.circular(radius),
              child: Image.asset(
                asset,
                width: width ?? size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => placeholder,
              ),
            ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({
    required this.practiceId,
    required this.size,
    required this.width,
    required this.radius,
  });

  final CalmPracticeId practiceId;
  final double size;
  final double? width;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: practiceId.color(context).withValues(alpha: 0.28),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(
        practiceId.icon,
        size: size * 0.46,
        color: context.colors.textPrimary,
      ),
    );
  }
}
