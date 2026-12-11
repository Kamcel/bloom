import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';

import 'package:bloom/features/support/widgets/support_destination.dart';
import 'package:flutter/material.dart';

/// The small card, used four times: journal, calm space, mood tracker and
/// shared experiences.
class SupportFeatureCard extends StatelessWidget {
  const SupportFeatureCard({
    super.key,
    required this.destination,
    required this.onTap,
    this.bgColor,
  });

  final SupportDestination destination;
  final VoidCallback onTap;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '${destination.title}. ${destination.subtitle}',
      excludeSemantics: true,
      child: Material(
        color: bgColor,
        //color: context.colors.card,
        borderRadius: AppRadius.cardAll,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.standard),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: destination
                            .color(context)
                            .withValues(alpha: 0.28),
                      ),
                      child: Icon(
                        destination.icon,
                        size: 22,
                        color: context.colors.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_outward_rounded,
                      size: 18,
                      color: context.colors.icon,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.standard),
                Text(
                  destination.title,
                  style: context.text.titleMedium?.copyWith(
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  destination.subtitle,
                  style: context.text.bodySmall?.copyWith(
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
