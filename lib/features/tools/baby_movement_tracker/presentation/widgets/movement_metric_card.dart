import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';

/// Small stat tile for history: icon, big value with unit, and caption.
class MovementMetricCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final String value;
  final String unit;
  final String label;

  const MovementMetricCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.value,
    required this.unit,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: AppInsets.card,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppSize.buttonLarge,
            height: AppSize.buttonLarge,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: iconBackground,
            ),
            child: Icon(icon, color: iconColor, size: AppSize.iconMedium),
          ),
          const SizedBox(height: AppSpacing.min),
          RichText(
            text: TextSpan(
              style: textTheme.headlineSmall?.copyWith(color: colors.onSurface),
              children: [
                TextSpan(text: value),
                TextSpan(
                  text: ' $unit',
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(label, style: textTheme.labelMedium),
        ],
      ),
    );
  }
}
