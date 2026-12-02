import 'package:bloom/core/theme/app_dimension.dart';
import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  final Widget statIcon;
  final String title;
  final String stat;
  final Color? backgroundColor;

  const StatCard({
    super.key,
    required this.statIcon,
    required this.title,
    required this.stat,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      height: 150,
      width: 150,
      padding: const EdgeInsets.all(AppSpacing.tight),
      decoration: BoxDecoration(
        color: colorScheme.onSurface,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainer,
                  shape: BoxShape.circle,
                ),
                child: statIcon,
              ),
              const SizedBox(width: AppSpacing.standard),
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.headlineMedium?.copyWith(
                    color: colorScheme.onPrimary,
                  ),
                ),
              ),
            ],
          ),
          Text(
            stat,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.headlineLarge?.copyWith(
              color: colorScheme.onPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
