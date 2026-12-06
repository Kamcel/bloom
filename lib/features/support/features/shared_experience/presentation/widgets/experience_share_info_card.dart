import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:flutter/material.dart';

/// Plain-language answer to "what will other women see?".
class ExperienceShareInfoCard extends StatelessWidget {
  const ExperienceShareInfoCard({super.key, required this.nameShownAs});

  /// "Anonymous" or the chosen display name.
  final String nameShownAs;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('If you share it', style: context.text.titleMedium),
          const SizedBox(height: AppSpacing.tight),
          _Line(
            icon: Icons.check_rounded,
            text: 'Your title, story and topic will be shown, after review.',
          ),
          _Line(
            icon: Icons.check_rounded,
            text: 'It will appear under the name: $nameShownAs.',
          ),
          const SizedBox(height: AppSpacing.standard),
          Text('Always private', style: context.text.titleMedium),
          const SizedBox(height: AppSpacing.tight),
          const _Line(
            icon: Icons.lock_outline_rounded,
            text: 'Your account details, location, journal and mood check-ins.',
          ),
        ],
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: context.colors.primary),
          const SizedBox(width: AppSpacing.tight),
          Expanded(child: Text(text, style: context.text.bodySmall)),
        ],
      ),
    );
  }
}
