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
    return Expanded(
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Stack(
          children: [
            Positioned(
              top: AppSpacing.standard,
              left: AppSpacing.standard,
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(shape: BoxShape.circle),
                    child: statIcon,
                  ),
                  SizedBox(width: AppSpacing.standard),
                  Text(title, style: textTheme.titleMedium),
                ],
              ),
            ),
            Positioned(child: Text(stat, style: textTheme.titleLarge)),
          ],
        ),
      ),
    );
  }
}
