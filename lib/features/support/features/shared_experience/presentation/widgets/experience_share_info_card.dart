import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ExperienceShareInfoCard extends StatelessWidget {
  const ExperienceShareInfoCard({super.key, required this.nameShownAs});

  final String nameShownAs;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.experienceShareInfoTitle, style: context.text.titleMedium),
          const SizedBox(height: AppSpacing.tight),
          _Line(icon: Icons.check_rounded, text: l10n.experienceShareInfoShown),
          _Line(
            icon: Icons.check_rounded,
            text: l10n.experienceShareInfoName(nameShownAs),
          ),
          const SizedBox(height: AppSpacing.standard),
          Text(
            l10n.experienceShareInfoPrivateTitle,
            style: context.text.titleMedium,
          ),
          const SizedBox(height: AppSpacing.tight),
          _Line(
            icon: Icons.lock_outline_rounded,
            text: l10n.experienceShareInfoPrivateDetails,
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
