import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/shared_experience/data/models/experience_attribution.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ExperienceAttributionBadge extends StatelessWidget {
  const ExperienceAttributionBadge({
    super.key,
    required this.attribution,
    required this.displayName,
  });

  final ExperienceAttribution attribution;
  final String? displayName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final label = attribution == ExperienceAttribution.anonymous
        ? l10n.experienceAttributionAnonymous
        : (displayName?.trim().isNotEmpty == true
              ? displayName!.trim()
              : l10n.experienceAttributionNamed);

    final isAnonymous = attribution == ExperienceAttribution.anonymous;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 13,
          backgroundColor: context.colors.primarySoft.withValues(alpha: 0.5),
          child: isAnonymous
              ? Icon(
                  Icons.person_outline_rounded,
                  size: 16,
                  color: context.colors.textPrimary,
                )
              : Text(
                  label.substring(0, 1).toUpperCase(),
                  style: context.text.labelSmall,
                ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.text.labelMedium,
          ),
        ),
      ],
    );
  }
}
